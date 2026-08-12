From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] diskwatch: add optional dependency smartmontools
Date: Wed, 12 Aug 2026 07:47:44 +0000
Message-ID: <551775.patch.5b391d178a28@nixpkgs.nixlore.dev>
In-Reply-To: <551775@nixpkgs.nixlore.dev>
References: <551775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551775/commits/5b391d178a28b705d82de7726c506b93f7d7a0f3
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskwatch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/di/diskwatch/package.nix b/pkgs/by-name/di/diskwatch/package.nix
index af5bba086197..103066e2b5b2 100644
--- a/pkgs/by-name/di/diskwatch/package.nix
+++ b/pkgs/by-name/di/diskwatch/package.nix
@@ -3,6 +3,10 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+
+  # full SMART attribute tables. Else, fallback to basic verified/failing flag from diskutil
+  withSmartmontools ? false,
+  smartmontools,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ versionCheckHook ];
 
+  buildInputs = lib.optionals withSmartmontools [ smartmontools ];
+
   doInstallCheck = true;
 
   meta = {
