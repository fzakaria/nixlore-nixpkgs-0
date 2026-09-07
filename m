From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] motrix-next: 3.9.7 -> 3.9.8
Date: Mon, 07 Sep 2026 16:51:14 +0000
Message-ID: <560946.patch.76a1f8b3f831@nixpkgs.nixlore.dev>
In-Reply-To: <560946@nixpkgs.nixlore.dev>
References: <560946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560946/commits/76a1f8b3f831bd810b520c098d44131effe7a539
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/motrix-next/fix-copy-path.patch | 13 +++++++++++++
 pkgs/by-name/mo/motrix-next/package.nix         | 16 +++++++++-------
 2 files changed, 22 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/mo/motrix-next/fix-copy-path.patch

diff --git a/pkgs/by-name/mo/motrix-next/fix-copy-path.patch b/pkgs/by-name/mo/motrix-next/fix-copy-path.patch
new file mode 100644
index 000000000000..8e04ce200967
--- /dev/null
+++ b/pkgs/by-name/mo/motrix-next/fix-copy-path.patch
@@ -0,0 +1,13 @@
+diff --git a/scripts/build-native-messaging-launcher.mjs b/scripts/build-native-messaging-launcher.mjs
+index e80f6137fd..1cecabafb6 100644
+--- a/scripts/build-native-messaging-launcher.mjs
++++ b/scripts/build-native-messaging-launcher.mjs
+@@ -26,7 +26,7 @@
+ 
+ execFileSync('cargo', cargoArgs, { cwd: tauriDir, stdio: 'inherit' })
+ 
+-const source = join(tauriDir, 'target', targetTriple, 'release', binaryName)
++const source = join(root, 'target', targetTriple, 'release', binaryName)
+ const destination = join(
+   tauriDir,
+   'generated-binaries',
diff --git a/pkgs/by-name/mo/motrix-next/package.nix b/pkgs/by-name/mo/motrix-next/package.nix
index 38c049afc4b1..a31d6ba9004d 100644
--- a/pkgs/by-name/mo/motrix-next/package.nix
+++ b/pkgs/by-name/mo/motrix-next/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   cargo-tauri,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
@@ -21,20 +21,20 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_11;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "motrix-next";
-  version = "3.9.7";
+  version = "3.9.8";
 
   src = fetchFromGitHub {
     owner = "AnInsomniacy";
     repo = "motrix-next";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-REB89vOrNKyqH39OVd/jQonDvuIIYpm5rrBYg6w6Vq8=";
+    hash = "sha256-Xg8atHZfz0qiVMyxJGzUhxkfJxxC6bkEMxXM/KOE1Tg=";
   };
 
-  cargoHash = "sha256-mffAas2SsiEL/IXYIsToe/hnMywsaRadEUEwIHOKZBo=";
+  cargoHash = "sha256-ebwJq2r7Akz8f01dtMglMPpaDs7KRqS74/TU2ypU1hw=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
@@ -43,8 +43,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       src
       ;
     inherit pnpm;
-    hash = "sha256-hdoXnfM+dn+I5T7EMklUB1L1FvywaI6hGpRGSQYkQvY=";
-    fetcherVersion = 3;
+    hash = "sha256-niT70XdE31nZhPU+053Er5mO1XpoVI51B2jrMR2SqJ4=";
+    fetcherVersion = 4;
   };
 
   nativeBuildInputs = [
@@ -60,6 +60,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
 
+  patches = [ ./fix-copy-path.patch ];
+
   # we don't want to wrap aria2c
   dontWrapGApps = true;
 
