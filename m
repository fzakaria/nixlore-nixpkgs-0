From: "ulic-youthlic" <ulic.youthlic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fcitx5-rose-pine: 0-unstable-2024-03-01 -> 0-unstable-2025-11-05
Date: Thu, 22 Oct 2026 13:19:11 +0000
Message-ID: <577368.patch.5b8839fc7610@nixpkgs.nixlore.dev>
In-Reply-To: <577368@nixpkgs.nixlore.dev>
References: <577368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577368/commits/5b8839fc761036e53c893a62f216d80a499be66b
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-rose-pine/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
index 9d9310299357..7ef6b712f20a 100644
--- a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
+++ b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "fcitx5-rose-pine";
-  version = "0-unstable-2024-03-01";
+  version = "0-unstable-2025-11-05";
 
   src = fetchFromGitHub {
     owner = "rose-pine";
     repo = "fcitx5";
-    rev = "148de09929c2e2f948376bb23bc25d72006403bc";
-    hash = "sha256-SpQ5ylHSDF5KCwKttAlXgrte3GA1cCCy/0OKNT1a3D8=";
+    rev = "01c291bc4fa5095c7a7c2ab177a9efc2042c5026";
+    hash = "sha256-pNFDzsURMsNUJRz1jjyOb9uLjCtMbNuo3ARvv0rsvLg=";
   };
 
   installPhase = ''
@@ -25,6 +25,9 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.updateScript = unstableGitUpdater {
     hardcodeZeroVersion = true;
   };
@@ -37,6 +40,6 @@ stdenvNoCC.mkDerivation {
       ulic-youthlic
     ];
     platforms = lib.platforms.all;
-    license = lib.licenses.unfree;
+    license = lib.licenses.mit;
   };
 }
