From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] desmume: enable gdb stub, add meta.mainProgram and versionCheckHook
Date: Mon, 09 Nov 2026 06:12:10 +0000
Message-ID: <585278.patch.5c0534d0cb4b@nixpkgs.nixlore.dev>
In-Reply-To: <585278@nixpkgs.nixlore.dev>
References: <585278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585278/commits/5c0534d0cb4bad912cede0daef6614ebf2579b1b
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desmume/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/de/desmume/package.nix b/pkgs/by-name/de/desmume/package.nix
index f410924919ad..7b470ace6864 100644
--- a/pkgs/by-name/de/desmume/package.nix
+++ b/pkgs/by-name/de/desmume/package.nix
@@ -15,6 +15,7 @@
   pkg-config,
   soundtouch,
   zlib,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -69,8 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dopenal=true"
     "-Dwifi=true"
+    "-Dgdb-stub=true"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://www.github.com/TASEmulators/desmume/";
     description = "Open-source Nintendo DS emulator";
@@ -81,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
       demo nds roms. DeSmuME is also able to emulate nearly all of the
       commercial nds rom titles which other DS Emulators aren't.
     '';
+    mainProgram = "desmume";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = lib.platforms.unix;
