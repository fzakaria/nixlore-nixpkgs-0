From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] chatgpt: validate release artifacts and publish updates atomically
Date: Mon, 12 Oct 2026 23:45:28 +0000
Message-ID: <573416.patch.0dd8f71c9074@nixpkgs.nixlore.dev>
In-Reply-To: <573416@nixpkgs.nixlore.dev>
References: <573416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573416/commits/0dd8f71c9074bce305edebbadc917982032e124d
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/package.nix     |   1 +
 pkgs/by-name/ch/chatgpt/test-update.nix |  30 ++++
 pkgs/by-name/ch/chatgpt/test-update.py  | 219 ++++++++++++++++++++++++
 pkgs/by-name/ch/chatgpt/update.sh       |  64 ++++++-
 4 files changed, 305 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/ch/chatgpt/test-update.nix
 create mode 100644 pkgs/by-name/ch/chatgpt/test-update.py

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index adb41649dc17..3e2109ba8c0b 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -258,6 +258,7 @@ stdenv.mkDerivation (finalAttrs: {
     sources = lib.importJSON ./source.json;
     source = finalAttrs.passthru.sources.${system} or (throw "chatgpt is not supported on ${system}");
     launcher = callPackage ./launcher.nix { };
+    tests.updater = callPackage ./test-update.nix { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ch/chatgpt/test-update.nix b/pkgs/by-name/ch/chatgpt/test-update.nix
new file mode 100644
index 000000000000..418471d5356c
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/test-update.nix
@@ -0,0 +1,30 @@
+{
+  runCommand,
+  python3,
+  bash,
+  coreutils,
+  dpkg,
+  gzip,
+  gnused,
+  jq,
+  libxml2,
+  nix,
+}:
+runCommand "chatgpt-updater-test"
+  {
+    nativeBuildInputs = [
+      python3
+      bash
+      coreutils
+      dpkg
+      gzip
+      gnused
+      jq
+      libxml2
+      nix
+    ];
+  }
+  ''
+    python3 ${./test-update.py} ${./update.sh}
+    touch "$out"
+  ''
diff --git a/pkgs/by-name/ch/chatgpt/test-update.py b/pkgs/by-name/ch/chatgpt/test-update.py
new file mode 100644
index 000000000000..346579a66de8
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/test-update.py
@@ -0,0 +1,219 @@
+"""Exercise release selection and publication without network access."""
+
+import base64
+import gzip
+import hashlib
+import io
+import json
+import os
+import shutil
+import subprocess
+import sys
+import tarfile
+import tempfile
+import unittest
+from pathlib import Path
+
+UPDATE_SCRIPT = Path(sys.argv.pop(1)).resolve()
+BASE_URL = "https://persistent.oaistatic.com/codex-app-prod"
+VERSION = "26.1007.21434"
+
+
+def digest(data):
+    return "sha256-" + base64.b64encode(hashlib.sha256(data).digest()).decode()
+
+
+def debian_archive(architecture, version=VERSION, package="chatgpt"):
+    control = f"Package: {package}\nVersion: {version}\nArchitecture: {architecture}\nMaintainer: Fixture\nDescription: Fixture\n".encode()
+    stream = io.BytesIO()
+    with tarfile.open(fileobj=stream, mode="w:gz") as archive:
+        member = tarfile.TarInfo("./control")
+        member.size = len(control)
+        archive.addfile(member, io.BytesIO(control))
+    result = b"!<arch>\n"
+    for name, data in [
+        ("debian-binary", b"2.0\n"),
+        ("control.tar.gz", stream.getvalue()),
+        ("data.tar.gz", gzip.compress(b"")),
+    ]:
+        header = f"{name + '/':<16}{0:<12}{0:<6}{0:<6}{'100644':<8}{len(data):<10}`\n".encode()
+        result += header + data + (b"\n" if len(data) % 2 else b"")
+    return result
+
+
+class UpdateTests(unittest.TestCase):
+    def setUp(self):
+        self.temporary = tempfile.TemporaryDirectory(prefix="chatgpt-update-test-")
+        self.addCleanup(self.temporary.cleanup)
+        self.root = Path(self.temporary.name)
+        self.bin = self.root / "bin"
+        self.bin.mkdir()
+        self.source = self.root / "source.json"
+        self.source.write_text('{"original": true}\n')
+        self.mapping = {}
+        self.metadata = {}
+        for architecture in ["amd64", "arm64"]:
+            self.set_linux_artifact(architecture, debian_archive(architecture))
+        darwin = self.root / "darwin.zip"
+        darwin.write_bytes(b"darwin fixture")
+        self.darwin_url = f"{BASE_URL}/ChatGPT-darwin-arm64-{VERSION}.zip"
+        self.mapping[self.darwin_url] = str(darwin)
+        self.jq = shutil.which("jq")
+        self.write_stub(
+            "curl",
+            """
+import json,os,sys
+from pathlib import Path
+mapping=json.loads(Path(os.environ['FIXTURE_MAPPING']).read_text())
+url=sys.argv[-1]
+sys.stdout.buffer.write(Path(mapping[url]).read_bytes())
+""",
+        )
+        self.write_stub(
+            "nix-prefetch-url",
+            """
+import hashlib,json,os,sys
+from pathlib import Path
+mapping=json.loads(Path(os.environ['FIXTURE_MAPPING']).read_text())
+url=sys.argv[-1]
+path=Path(mapping[url])
+with open(os.environ['PREFETCH_LOG'],'a') as log: log.write(url+'\\n')
+print(hashlib.sha256(path.read_bytes()).hexdigest())
+if '--print-path' in sys.argv: print(path)
+""",
+        )
+
+    def write_stub(self, name, text):
+        path = self.bin / name
+        path.write_text(f"#!{sys.executable}\n" + text)
+        path.chmod(0o755)
+
+    def set_linux_artifact(self, architecture, data):
+        artifact = self.root / f"{architecture}.deb"
+        artifact.write_bytes(data)
+        filename = f"pool/main/c/chatgpt/chatgpt_{VERSION}_{architecture}.deb"
+        self.mapping[f"{BASE_URL}/linux/deb/{filename}"] = str(artifact)
+        self.metadata[architecture] = {
+            "Package": "chatgpt",
+            "Version": VERSION,
+            "Architecture": architecture,
+            "Filename": filename,
+            "Size": str(len(data)),
+            "SHA256": hashlib.sha256(data).hexdigest(),
+        }
+
+    def run_update(self, success=True, darwin_url=None):
+        appcast = self.root / "appcast.xml"
+        size = (self.root / "darwin.zip").stat().st_size
+        appcast.write_text(
+            f'<rss xmlns:sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle"><channel><item><sparkle:shortVersionString>{VERSION}</sparkle:shortVersionString><enclosure url="{darwin_url or self.darwin_url}" length="{size}"/></item></channel></rss>'
+        )
+        self.mapping[f"{BASE_URL}/appcast.xml"] = str(appcast)
+        for architecture, fields in self.metadata.items():
+            index = self.root / f"{architecture}.gz"
+            index.write_bytes(
+                gzip.compress(
+                    "".join(
+                        f"{key}: {value}\n" for key, value in fields.items()
+                    ).encode()
+                )
+            )
+            self.mapping[
+                f"{BASE_URL}/linux/deb/dists/stable/main/binary-{architecture}/Packages.gz"
+            ] = str(index)
+        mapping_path = self.root / "mapping.json"
+        mapping_path.write_text(json.dumps(self.mapping))
+        environment = {
+            **os.environ,
+            "PATH": f"{self.bin}:{os.environ['PATH']}",
+            "SOURCE_JSON": str(self.source),
+            "FIXTURE_MAPPING": str(mapping_path),
+            "PREFETCH_LOG": str(self.root / "prefetch.log"),
+        }
+        result = subprocess.run(
+            ["bash", str(UPDATE_SCRIPT)],
+            env=environment,
+            capture_output=True,
+            text=True,
+            timeout=20,
+            check=False,
+        )
+        if success:
+            self.assertEqual(result.returncode, 0, result.stderr)
+        else:
+            self.assertNotEqual(result.returncode, 0, result.stdout + result.stderr)
+            self.assertEqual(self.source.read_text(), '{"original": true}\n')
+        self.assertEqual(list(self.root.glob(".chatgpt-source.*")), [])
+        return result
+
+    def test_valid_update(self):
+        self.run_update()
+        data = json.loads(self.source.read_text())
+        for architecture, system in [
+            ("amd64", "x86_64-linux"),
+            ("arm64", "aarch64-linux"),
+        ]:
+            self.assertEqual(
+                data[system]["src"]["hash"],
+                digest((self.root / f"{architecture}.deb").read_bytes()),
+            )
+        self.assertEqual(set(data), {"aarch64-darwin", "aarch64-linux", "x86_64-linux"})
+
+    def test_unchanged_skips_artifact_downloads(self):
+        self.run_update()
+        (self.root / "prefetch.log").unlink()
+        self.run_update()
+        self.assertFalse((self.root / "prefetch.log").exists())
+
+    def test_wrong_digest_preserves_source(self):
+        self.metadata["amd64"]["SHA256"] = "0" * 64
+        self.run_update(success=False)
+
+    def test_wrong_size_preserves_source(self):
+        self.metadata["arm64"]["Size"] = "1"
+        self.run_update(success=False)
+
+    def test_wrong_control_architecture(self):
+        self.set_linux_artifact("amd64", debian_archive("arm64"))
+        self.run_update(success=False)
+
+    def test_wrong_control_version(self):
+        self.set_linux_artifact("amd64", debian_archive("amd64", version="1.0"))
+        self.run_update(success=False)
+
+    def test_wrong_control_package(self):
+        self.set_linux_artifact("amd64", debian_archive("amd64", package="other"))
+        self.run_update(success=False)
+
+    def test_invalid_debian_archive(self):
+        self.set_linux_artifact("amd64", b"invalid archive")
+        self.run_update(success=False)
+
+    def test_unexpected_linux_path(self):
+        self.metadata["amd64"]["Filename"] = "../other.deb"
+        self.run_update(success=False)
+        self.assertFalse((self.root / "prefetch.log").exists())
+
+    def test_unexpected_darwin_host(self):
+        self.run_update(
+            success=False,
+            darwin_url=f"https://example.org/ChatGPT-darwin-arm64-{VERSION}.zip",
+        )
+        self.assertFalse((self.root / "prefetch.log").exists())
+
+    def test_failed_json_generation_preserves_source(self):
+        self.write_stub(
+            "jq",
+            f"""
+import os,sys
+if '-n' in sys.argv:
+    print('{{')
+    sys.exit(1)
+os.execv({self.jq!r},[{self.jq!r},*sys.argv[1:]])
+""",
+        )
+        self.run_update(success=False)
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index fd5078d2be60..3afff3c7e9ef 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gzip jq libxml2
+#!nix-shell -i bash -p curl gzip jq libxml2 dpkg
 # shellcheck shell=bash
 
 set -o errexit
@@ -12,6 +12,29 @@ LINUX_REPOSITORY_URL="$BASE_URL/linux/deb"
 
 SOURCE_JSON=${SOURCE_JSON:-"$(dirname "${BASH_SOURCE[0]}")/source.json"}
 
+fail() {
+  echo "chatgpt update: $*" >&2
+  exit 1
+}
+
+prefetch() {
+  local url=$1 expected_size=$2 expected_hash=${3:-} version=${4:-} architecture=${5:-}
+  local output hash path
+  output=$(nix-prefetch-url --print-path "$url")
+  hash=$(head -n 1 <<< "$output")
+  path=$(tail -n 1 <<< "$output")
+  [[ -f "$path" ]] || fail "prefetch did not return an artifact path"
+  [[ $(wc -c < "$path") -eq "$expected_size" ]] || fail "artifact size mismatch for $url"
+  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$hash")
+  if [[ -n "$expected_hash" ]]; then
+    [[ "$hash" == "$expected_hash" ]] || fail "artifact SHA256 mismatch for $url"
+    [[ $(dpkg-deb --field "$path" Package) == chatgpt ]] || fail "unexpected Debian package"
+    [[ $(dpkg-deb --field "$path" Version) == "$version" ]] || fail "Debian version mismatch"
+    [[ $(dpkg-deb --field "$path" Architecture) == "$architecture" ]] || fail "Debian architecture mismatch"
+  fi
+  printf '%s\n' "$hash"
+}
+
 get_field() {
   local field="$1"
   local metadata="$2"
@@ -30,6 +53,10 @@ fetch_linux_metadata() {
 DARWIN_XML=$(curl --fail --location --silent --show-error "$DARWIN_APPCAST_URL")
 DARWIN_VERSION=$(xmllint --xpath '/rss/channel/item[1]/*[local-name()="shortVersionString"]/text()' - <<< "$DARWIN_XML")
 DARWIN_URL=$(xmllint --xpath 'string(//item[1]/enclosure/@url)' - <<< "$DARWIN_XML")
+DARWIN_SIZE=$(xmllint --xpath 'string(//item[1]/enclosure/@length)' - <<< "$DARWIN_XML")
+[[ "$DARWIN_VERSION" =~ ^[0-9]+(\.[0-9]+)+$ ]] || fail "invalid Darwin version"
+[[ "$DARWIN_URL" == "$BASE_URL/ChatGPT-darwin-arm64-$DARWIN_VERSION.zip" ]] || fail "unexpected Darwin URL"
+[[ "$DARWIN_SIZE" =~ ^[1-9][0-9]*$ ]] || fail "invalid Darwin artifact size"
 
 for pair in \
   "x86_64-linux amd64" \
@@ -42,13 +69,24 @@ for pair in \
 
   version=$(get_field Version "$metadata")
   filename=$(get_field Filename "$metadata")
+  size=$(get_field Size "$metadata")
+  published_hash=$(get_field SHA256 "$metadata")
+  [[ "$version" =~ ^[0-9]+(\.[0-9]+)+$ ]] || fail "invalid Linux version"
+  [[ "$filename" == "pool/main/c/chatgpt/chatgpt_${version}_${architecture}.deb" ]] || fail "unexpected Debian artifact path"
+  [[ "$size" =~ ^[1-9][0-9]*$ ]] || fail "invalid Debian artifact size"
+  [[ "$published_hash" =~ ^[0-9a-f]{64}$ ]] || fail "invalid Debian SHA256"
+  published_hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$published_hash")
 
   if [[ "$system" == x86_64-linux ]]; then
     AMD64_VERSION=$version
     AMD64_URL="$LINUX_REPOSITORY_URL/$filename"
+    AMD64_SIZE=$size
+    AMD64_EXPECTED_HASH=$published_hash
   else
     ARM64_VERSION=$version
     ARM64_URL="$LINUX_REPOSITORY_URL/$filename"
+    ARM64_SIZE=$size
+    ARM64_EXPECTED_HASH=$published_hash
   fi
 done
 
@@ -59,23 +97,29 @@ if [[ -f "$SOURCE_JSON" ]] && jq -e \
   --arg amd64_url "$AMD64_URL" \
   --arg arm64_version "$ARM64_VERSION" \
   --arg arm64_url "$ARM64_URL" \
+  --arg amd64_hash "$AMD64_EXPECTED_HASH" \
+  --arg arm64_hash "$ARM64_EXPECTED_HASH" \
   '.["aarch64-darwin"].version == $darwin_version
     and .["aarch64-darwin"].src.url == $darwin_url
     and .["x86_64-linux"].version == $amd64_version
     and .["x86_64-linux"].src.url == $amd64_url
     and .["aarch64-linux"].version == $arm64_version
-    and .["aarch64-linux"].src.url == $arm64_url' \
+    and .["aarch64-linux"].src.url == $arm64_url
+    and .["x86_64-linux"].src.hash == $amd64_hash
+    and .["aarch64-linux"].src.hash == $arm64_hash' \
   "$SOURCE_JSON" >/dev/null; then
   echo "chatgpt is already up to date" >&2
   exit 0
 fi
 
-DARWIN_HASH=$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 "$(nix-prefetch-url "$DARWIN_URL")")
-AMD64_HASH=$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 "$(nix-prefetch-url "$AMD64_URL")")
-ARM64_HASH=$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 "$(nix-prefetch-url "$ARM64_URL")")
+DARWIN_HASH=$(prefetch "$DARWIN_URL" "$DARWIN_SIZE")
+AMD64_HASH=$(prefetch "$AMD64_URL" "$AMD64_SIZE" "$AMD64_EXPECTED_HASH" "$AMD64_VERSION" amd64)
+ARM64_HASH=$(prefetch "$ARM64_URL" "$ARM64_SIZE" "$ARM64_EXPECTED_HASH" "$ARM64_VERSION" arm64)
+
+# Render beside the destination so rename is atomic and failures preserve it.
+temporary_json=$(mktemp "$(dirname "$SOURCE_JSON")/.chatgpt-source.XXXXXX")
+trap 'rm -f -- "$temporary_json"' EXIT
+trap 'exit 1' HUP INT TERM
 
 jq -n \
   --arg darwin_version "$DARWIN_VERSION" \
@@ -100,4 +144,6 @@ jq -n \
       "version": $amd64_version,
       "src": { "url": $amd64_url, "hash": $amd64_hash }
     }
-  }' > "$SOURCE_JSON"
+  }' > "$temporary_json"
+chmod 644 "$temporary_json"
+mv -- "$temporary_json" "$SOURCE_JSON"
