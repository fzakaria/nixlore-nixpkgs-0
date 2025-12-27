From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-bluetooth: add updateScript
Date: Sat, 27 Dec 2025 22:58:33 +0000
Message-ID: <474660.patch.d4cba2cc3537@nixpkgs.nixlore.dev>
In-Reply-To: <474660@nixpkgs.nixlore.dev>
References: <474660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474660/commits/d4cba2cc3537cb4688445b9818e2f02e0775239c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
---
 pkgs/by-name/ro/rofi-bluetooth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-bluetooth/package.nix b/pkgs/by-name/ro/rofi-bluetooth/package.nix
index b07bcf0a0755..3f84134195d7 100644
--- a/pkgs/by-name/ro/rofi-bluetooth/package.nix
+++ b/pkgs/by-name/ro/rofi-bluetooth/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   bc,
   bluez,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
@@ -37,6 +38,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Rofi-based interface to connect to bluetooth devices and display status info";
     homepage = "https://github.com/nickclyde/rofi-bluetooth";
