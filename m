From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] keyguard: support the ssh agent
Date: Sat, 28 Feb 2026 21:34:27 +0000
Message-ID: <495316.patch.40539d596698@nixpkgs.nixlore.dev>
In-Reply-To: <495316@nixpkgs.nixlore.dev>
References: <495316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495316/commits/40539d596698268bf6262bdc2cd2b34d75d86d50
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/package.nix   |  8 +++++++-
 pkgs/by-name/ke/keyguard/ssh-agent.nix | 20 ++++++++++++++++++++
 pkgs/by-name/ke/keyguard/update.sh     |  2 +-
 3 files changed, 28 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ke/keyguard/ssh-agent.nix

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 540732beea6c..7c0a7d2ddde7 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   alsa-lib,
   autoPatchelfHook,
+  callPackage,
   cups,
   fetchFromGitHub,
   file,
@@ -84,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp --recursive desktopApp/build/compose/binaries/main-release/app/Keyguard $out
     install -D --mode=0644 $out/lib/Keyguard.png $out/share/icons/hicolor/512x512/apps/keyguard.png
+    install -D --mode=0755 ${finalAttrs.passthru.sshAgent}/bin/keyguard-ssh-agent \
+      $out/lib/app/resources/keyguard-ssh-agent
 
     install -Dm444 -t $out/share/applications/ desktopApp/flatpak/*.desktop
     install -Dm444 desktopApp/flatpak/icon.svg $out/share/icons/hicolor/scalable/apps/com.artemchep.keyguard.svg
@@ -92,7 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    sshAgent = callPackage ./ssh-agent.nix { inherit (finalAttrs) src version; };
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Alternative client for the Bitwarden platform, created to provide the best user experience possible";
diff --git a/pkgs/by-name/ke/keyguard/ssh-agent.nix b/pkgs/by-name/ke/keyguard/ssh-agent.nix
new file mode 100644
index 000000000000..28059eab1d7c
--- /dev/null
+++ b/pkgs/by-name/ke/keyguard/ssh-agent.nix
@@ -0,0 +1,20 @@
+{
+  src,
+  version,
+
+  protobuf,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "keyguard-ssh-agent";
+  inherit src version;
+
+  sourceRoot = "${src.name}/desktopSshAgent/src";
+
+  cargoHash = "sha256-P9kGoaCCOMOT7Ry2PU6aMzDoy+oKikXlcRBTDc8j3bw=";
+
+  nativeBuildInputs = [ protobuf ];
+
+  doCheck = false;
+}
diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh
index e3119be3c96f..c3f94b31d332 100755
--- a/pkgs/by-name/ke/keyguard/update.sh
+++ b/pkgs/by-name/ke/keyguard/update.sh
@@ -26,4 +26,4 @@ sed -i 's/tag = "r[0-9]\+\(\.[0-9]\+\)\?";/tag = "'"$latestTag"'";/g' "$ROOT/pac
 
 # the only thing preventing us simply using `nix-update-script` is the weird
 # tagging practice of upstream
-nix-update --version skip keyguard
+nix-update --version skip keyguard --subpackage sshAgent
