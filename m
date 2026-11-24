From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libkrunfw: 5.5.0 -> 5.6.4
Date: Tue, 24 Nov 2026 17:06:16 +0000
Message-ID: <592646.patch.593579e1c65b@nixpkgs.nixlore.dev>
In-Reply-To: <592646@nixpkgs.nixlore.dev>
References: <592646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592646/commits/593579e1c65bbcfcb59c4e762bcb6e917071ee42
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrunfw/package.nix | 33 +++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libkrunfw/package.nix b/pkgs/by-name/li/libkrunfw/package.nix
index dedd6c90d58d..b229dedde2c8 100644
--- a/pkgs/by-name/li/libkrunfw/package.nix
+++ b/pkgs/by-name/li/libkrunfw/package.nix
@@ -10,6 +10,9 @@
   perl,
   elfutils,
   python3,
+  nix-update-script,
+  writeShellScript,
+  _experimental-update-script-combinators,
   variant ? null,
 }:
 
@@ -21,25 +24,27 @@ assert lib.elem variant [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkrunfw" + lib.optionalString (variant != null) "-${variant}";
-  version = "5.5.0";
+  version = "5.6.4";
+  kernelVersion = "6.12.115";
 
   kernelSrc = fetchurl {
-    url = "mirror://kernel/linux/kernel/v6.x/linux-6.12.91.tar.xz";
-    hash = "sha256-D/KrnhafnxlIVXRx+7RQ0wGPjFt3yvKI4aOYJYJZeWk=";
+    url = "https://github.com/libkrun/linux/archive/refs/tags/v${finalAttrs.version}-${finalAttrs.kernelVersion}.tar.gz";
+    hash = "sha256-BQ/OqWtgfknxNfJwRyvJU0bBcsnW31+SVq6295cmddU=";
   };
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "libkrun";
     repo = "libkrunfw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MF1oDqhS4xqyQJIntl4DBfDBvuqCxQn9Zdws82Tn5Gg=";
+    hash = "sha256-jf8z5dIVIiE5YFElolDxij3k8c8nBeDPhnnCiuhb0YE=";
   };
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace-fail 'curl $(KERNEL_REMOTE) -o $(KERNEL_TARBALL)' 'ln -s ${finalAttrs.kernelSrc} $(KERNEL_TARBALL)'
+      --replace-fail 'curl -L $(KERNEL_REMOTE) -o $(KERNEL_TARBALL)' 'ln -s ${finalAttrs.kernelSrc} $(KERNEL_TARBALL)'
   '';
 
   nativeBuildInputs = [
@@ -73,6 +78,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { extraArgs = [ "--src-only" ]; })
+    (writeShellScript "update-libkrun-kernel" ''
+      set -eou pipefail
+
+      src="$(nix-build --no-out-link -A "$UPDATE_NIX_ATTR_PATH.src")"
+      kver="$(sed -n 's/^KERNEL_VERSION = //p' "$src/Makefile")"
+      sed -i "s/kernelVersion = \".*\";/kernelVersion = \"$kver\";/" "pkgs/by-name/li/libkrunfw/package.nix"
+    '')
+    (nix-update-script {
+      extraArgs = [
+        "--version=skip"
+        "--custom-dep"
+        "kernelSrc"
+      ];
+    })
+  ];
+
   meta = {
     description = "Dynamic library bundling the guest payload consumed by libkrun";
     homepage = "https://github.com/libkrun/libkrunfw";
