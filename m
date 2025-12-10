From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxypin: remove update-gitHashes.py
Date: Wed, 10 Dec 2025 08:58:40 +0000
Message-ID: <469532.patch.ed5366b4523f@nixpkgs.nixlore.dev>
In-Reply-To: <469532@nixpkgs.nixlore.dev>
References: <469532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469532/commits/ed5366b4523f6ebe90b9251279e7bad753f74fd1
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxypin/git-hashes.json     |  4 ++
 pkgs/by-name/pr/proxypin/gitHashes.json      |  4 --
 pkgs/by-name/pr/proxypin/package.nix         |  4 +-
 pkgs/by-name/pr/proxypin/update-gitHashes.py | 51 --------------------
 4 files changed, 6 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/pr/proxypin/git-hashes.json
 delete mode 100644 pkgs/by-name/pr/proxypin/gitHashes.json
 delete mode 100755 pkgs/by-name/pr/proxypin/update-gitHashes.py

diff --git a/pkgs/by-name/pr/proxypin/git-hashes.json b/pkgs/by-name/pr/proxypin/git-hashes.json
new file mode 100644
index 000000000000..3111e216e5c0
--- /dev/null
+++ b/pkgs/by-name/pr/proxypin/git-hashes.json
@@ -0,0 +1,4 @@
+{
+  "desktop_multi_window": "sha256-Tbl0DOxW1F8V2Kj34gcNRbBqr5t9Iq74qCT26deqFdQ=",
+  "flutter_code_editor": "sha256-B9aJh6e6iLBZAcacucsT9szWWBwWVBBPDhbKQfnxc6I="
+}
diff --git a/pkgs/by-name/pr/proxypin/gitHashes.json b/pkgs/by-name/pr/proxypin/gitHashes.json
deleted file mode 100644
index 3111e216e5c0..000000000000
--- a/pkgs/by-name/pr/proxypin/gitHashes.json
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  "desktop_multi_window": "sha256-Tbl0DOxW1F8V2Kj34gcNRbBqr5t9Iq74qCT26deqFdQ=",
-  "flutter_code_editor": "sha256-B9aJh6e6iLBZAcacucsT9szWWBwWVBBPDhbKQfnxc6I="
-}
diff --git a/pkgs/by-name/pr/proxypin/package.nix b/pkgs/by-name/pr/proxypin/package.nix
index eb326baa4bbe..4996a88502d8 100644
--- a/pkgs/by-name/pr/proxypin/package.nix
+++ b/pkgs/by-name/pr/proxypin/package.nix
@@ -24,7 +24,7 @@ flutter332.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   postPatch = ''
     substituteInPlace linux/my_application.cc \
@@ -52,7 +52,7 @@ flutter332.buildFlutterApplication {
     ${lib.getExe flutter332} pub get
     ${lib.getExe yq-go} eval --output-format=json --prettyPrint pubspec.lock > $PACKAGE_DIR/pubspec.lock.json
     popd
-    $PACKAGE_DIR/update-gitHashes.py
+    $(nix eval --file . dart.fetchGitHashesScript) --input $PACKAGE_DIR/pubspec.lock.json --output $PACKAGE_DIR/git-hashes.json
   '';
 
   meta = {
diff --git a/pkgs/by-name/pr/proxypin/update-gitHashes.py b/pkgs/by-name/pr/proxypin/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/pr/proxypin/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
