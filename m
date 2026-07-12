From: "maximsmol" <maximsmol@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waterfox: init at 6.6.16.1
Date: Sun, 12 Jul 2026 19:06:48 +0000
Message-ID: <541154.patch.e4e721232ffd@nixpkgs.nixlore.dev>
In-Reply-To: <541154@nixpkgs.nixlore.dev>
References: <541154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541154/commits/e4e721232ffdeb0911aad451f70ce59ace11c98d
X-GitHub-Login: maximsmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: maximsmol <maximsmol@noreply.codeberg.org>
---
 nixos/tests/all-tests.nix                     |   4 +
 .../networking/browsers/firefox/wrapper.nix   |   2 +
 .../wa/waterfox-bin-unwrapped/package.nix     | 143 ++++++++++++++++++
 .../wa/waterfox-bin-unwrapped/update.py       |  52 +++++++
 .../wa/waterfox-bin-unwrapped/version.json    |  15 ++
 pkgs/top-level/all-packages.nix               |   5 +
 6 files changed, 221 insertions(+)
 create mode 100644 pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix
 create mode 100755 pkgs/by-name/wa/waterfox-bin-unwrapped/update.py
 create mode 100644 pkgs/by-name/wa/waterfox-bin-unwrapped/version.json

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5e7a1a12a29c..ebc522a4336a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1852,6 +1852,10 @@ in
   wasabibackend = runTest ./wasabibackend.nix;
   wastebin = runTest ./wastebin.nix;
   watchdogd = runTest ./watchdogd.nix;
+  waterfox-bin = runTest {
+    imports = [ ./firefox.nix ];
+    _module.args.firefoxPackage = pkgs.waterfox-bin;
+  };
   webhook = runTest ./webhook.nix;
   weblate = runTest ./web-apps/weblate.nix;
   wg-access-server = runTest ./wg-access-server.nix;
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 149a3f13e54d..9653c745f333 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -70,6 +70,7 @@ let
       pkcs11Modules ? [ ],
       useGlvnd ? (!isDarwin),
       cfg ? config.${applicationName} or { },
+      strictDeps ? false,
 
       ## Following options are needed for extra prefs & policies
       # For more information about anti tracking (german website)
@@ -215,6 +216,7 @@ let
     in
     stdenv.mkDerivation (finalAttrs: {
       __structuredAttrs = true;
+      inherit strictDeps;
       inherit pname version;
 
       desktopItem = makeDesktopItem (
diff --git a/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix
new file mode 100644
index 000000000000..a7ef9af356c1
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  config,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  alsa-lib,
+  curl,
+  dbus-glib,
+  gtk3,
+  libxtst,
+  libva,
+  pciutils,
+  pipewire,
+  adwaita-icon-theme,
+  writeText,
+  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
+  applicationName ? "Waterfox",
+  undmg,
+  nixosTests,
+}:
+
+let
+
+  inherit (lib.importJSON ./version.json)
+    version
+    sources
+    ;
+
+  binaryName = "waterfox";
+
+  waterfoxPlatforms = {
+    x86_64-linux = "Linux_x86_64";
+    # bundles are universal and can be re-used for both darwin architectures
+    aarch64-darwin = "Darwin_x86_64-aarch64";
+    x86_64-darwin = "Darwin_x86_64-aarch64";
+  };
+
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  arch = waterfoxPlatforms.${stdenv.hostPlatform.system} or throwSystem;
+
+  policies = {
+    DisableAppUpdate = true;
+  }
+  // config.waterfox.policies or { };
+
+  policiesJson = writeText "waterfox-policies.json" (builtins.toJSON { inherit policies; });
+
+  source = lib.findFirst (source: source.arch == arch) { } sources;
+in
+
+stdenv.mkDerivation {
+  pname = "waterfox-bin-unwrapped";
+  inherit version;
+
+  src = fetchurl { inherit (source) url hash; };
+
+  sourceRoot = lib.optional stdenv.hostPlatform.isDarwin ".";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    autoPatchelfHook
+    patchelfUnstable
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    undmg
+  ];
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    gtk3
+    adwaita-icon-theme
+    alsa-lib
+    dbus-glib
+    libxtst
+  ];
+  runtimeDependencies = [
+    curl
+    pciutils
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libva.out
+  ];
+  appendRunpaths = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "${pipewire}/lib"
+  ];
+  # Firefox uses "relrhack" to manually process relocations from a fixed offset
+  patchelfFlags = [ "--no-clobber-old-sections" ];
+
+  # don't break code signing
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/Applications
+        mv Waterfox*.app "$out/Applications/${applicationName}.app"
+      ''
+    else
+      ''
+        mkdir -p "$prefix/lib/waterfox-bin-${version}"
+        cp -r * "$prefix/lib/waterfox-bin-${version}"
+
+        mkdir -p "$out/bin"
+        ln -s "$prefix/lib/waterfox-bin-${version}/waterfox" "$out/bin/${binaryName}"
+
+        # See: https://github.com/mozilla/policy-templates/blob/master/README.md
+        mkdir -p "$out/lib/waterfox-bin-${version}/distribution";
+        ln -s ${policiesJson} "$out/lib/waterfox-bin-${version}/distribution/policies.json";
+      '';
+
+  passthru = {
+    inherit applicationName binaryName;
+    libName = "waterfox-bin-${version}";
+    ffmpegSupport = true;
+    gssSupport = true;
+    gtk3 = gtk3;
+
+    # update with:
+    # $ nix-shell maintainers/scripts/update.nix --argstr package waterfox-bin-unwrapped
+    updateScript = ./update.py;
+
+    tests = { inherit (nixosTests) waterfox-bin; };
+  };
+
+  meta = {
+    changelog = "https://www.waterfox.com/releases/${version}/";
+    description = "Waterfox, a privacy focused, performance oriented browser based on Firefox (binary package)";
+    homepage = "https://www.waterfox.com/";
+    license = lib.licenses.mpl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = builtins.attrNames waterfoxPlatforms;
+    hydraPlatforms = [ ];
+    maintainers = with lib.maintainers; [
+      maximsmol
+    ];
+    mainProgram = binaryName;
+  };
+}
diff --git a/pkgs/by-name/wa/waterfox-bin-unwrapped/update.py b/pkgs/by-name/wa/waterfox-bin-unwrapped/update.py
new file mode 100755
index 000000000000..4c4b4753b122
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox-bin-unwrapped/update.py
@@ -0,0 +1,52 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python3 --packages python3 prefetch-yarn-deps nix-prefetch-git nix-prefetch
+
+import json
+from pathlib import Path
+from sys import stderr
+from urllib.parse import quote
+from urllib.request import Request, urlopen
+from base64 import b64encode
+
+
+def main() -> None:
+    headers = {"User-Agent": "nixpkgs update.py"}
+
+    print("Fetching latest release off GitHub", file=stderr)
+    with urlopen(
+        Request(
+            "https://api.github.com/repos/BrowserWorks/waterfox/releases/latest",
+            headers=headers,
+        )
+    ) as resp:
+        latest = json.loads(resp.read().decode())
+        tag = latest["tag_name"]
+
+    sources = [
+        ("Linux_x86_64", f"waterfox-{tag}.tar.bz2"),
+        ("Darwin_x86_64-aarch64", f"Waterfox {tag}.dmg"),
+    ]
+
+    out = {"version": tag, "sources": []}
+
+    print("Fetching hashes", file=stderr)
+    for arch, filename in sources:
+        src = f"https://cdn.waterfox.com/waterfox/releases/{quote(tag)}/{quote(arch)}/{quote(filename)}"
+        with urlopen(Request(src + quote(".sha512"), headers=headers)) as resp:
+            src_hash = resp.read().split(b"  ")[0].decode()
+
+            out["sources"].append(
+                {
+                    "url": src,
+                    "hash": f"sha512-{b64encode(bytes.fromhex(src_hash)).decode()}",
+                    "arch": arch,
+                }
+            )
+
+    (Path(__file__).parent / "version.json").write_text(
+        json.dumps(out, indent=2) + "\n"
+    )
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/wa/waterfox-bin-unwrapped/version.json b/pkgs/by-name/wa/waterfox-bin-unwrapped/version.json
new file mode 100644
index 000000000000..6a3c91ca7c7d
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox-bin-unwrapped/version.json
@@ -0,0 +1,15 @@
+{
+  "version": "6.6.16.1",
+  "sources": [
+    {
+      "url": "https://cdn.waterfox.com/waterfox/releases/6.6.16.1/Linux_x86_64/waterfox-6.6.16.1.tar.bz2",
+      "hash": "sha512-MW3qiphn/b5cxqyi1zJIQSa+70vMveWuJLxxw3CqPQ+l9WBb2Em5yEB9LuRg0QKoN790iped6binSmvHLWj4xQ==",
+      "arch": "Linux_x86_64"
+    },
+    {
+      "url": "https://cdn.waterfox.com/waterfox/releases/6.6.16.1/Darwin_x86_64-aarch64/Waterfox%206.6.16.1.dmg",
+      "hash": "sha512-WNtxepp6Acr1OeSz/AXFFZ4NmK8K6FpC/tJMtH6nWMkxBzpJZPTCFWr4PGpki+Aq2pR1k+pzeYIYIQySu/yDIg==",
+      "arch": "Darwin_x86_64-aarch64"
+    }
+  ]
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05377ba9281c..691b9f7e3c3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8769,6 +8769,11 @@ with pkgs;
     pname = "floorp-bin";
   };
 
+  waterfox-bin = wrapFirefox waterfox-bin-unwrapped {
+    pname = "waterfox-bin";
+    strictDeps = true;
+  };
+
   inherit
     ({
       freeoffice = callPackage ../applications/office/softmaker/freeoffice.nix { };
