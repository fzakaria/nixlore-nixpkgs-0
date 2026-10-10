From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] game-devices-udev-rules: modernize
Date: Sat, 10 Oct 2026 16:24:32 +0000
Message-ID: <572540.patch.559caf15e76c@nixpkgs.nixlore.dev>
In-Reply-To: <572540@nixpkgs.nixlore.dev>
References: <572540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572540/commits/559caf15e76cc4408636d8acab3493ea893fec7c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ga/game-devices-udev-rules/package.nix    | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ga/game-devices-udev-rules/package.nix b/pkgs/by-name/ga/game-devices-udev-rules/package.nix
index 8ee825a2df33..46a5059951e6 100644
--- a/pkgs/by-name/ga/game-devices-udev-rules/package.nix
+++ b/pkgs/by-name/ga/game-devices-udev-rules/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
   stdenv,
-  fetchFromCodeberg,
   bash,
+  fetchFromCodeberg,
+  meson,
+  ninja,
+  nix-update-script,
   udevCheckHook,
 }:
 
@@ -10,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "game-devices-udev-rules";
   version = "1.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromCodeberg {
     owner = "fabiscafe";
     repo = "game-devices-udev";
@@ -17,29 +23,31 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-EWEfmKSSnJqVYx8oTxJu2el7bA6hEngHQ0a0kiffdNA=";
   };
 
+  postPatch = ''
+    substituteInPlace src/powera-gdu.rules \
+      --replace-fail '"/bin/sh -c' '"${lib.getExe bash} -c'
+  '';
+
   nativeBuildInputs = [
+    meson
+    ninja
     udevCheckHook
   ];
 
   doInstallCheck = true;
-
-  postInstall = ''
-    install -Dm444 -t "$out/lib/udev/rules.d" src/*.rules
-    substituteInPlace $out/lib/udev/rules.d/powera-gdu.rules \
-      --replace-fail "/bin/sh" "${bash}/bin/bash"
-  '';
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Udev rules to make supported controllers available with user-grade permissions";
-    homepage = "https://codeberg.org/fabiscafe/game-devices-udev";
-    license = lib.licenses.mit;
     longDescription = ''
       These udev rules are intended to be used as a package under 'services.udev.packages'.
       They will not be activated if installed as 'environment.systemPackages' or 'users.user.<user>.packages'.
-
       Additionally, you may need to enable 'hardware.uinput'.
     '';
-    platforms = lib.platforms.linux;
+    homepage = "https://codeberg.org/fabiscafe/game-devices-udev";
+    changelog = "https://codeberg.org/fabiscafe/game-devices-udev/src/tag/${finalAttrs.version}/NEWS.md";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux;
   };
 })
