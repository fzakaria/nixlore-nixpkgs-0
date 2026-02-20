From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] elegant-sddm: avoid .dev outputs propagation
Date: Fri, 20 Feb 2026 02:20:41 +0000
Message-ID: <492336.patch.f1058fdf675d@nixpkgs.nixlore.dev>
In-Reply-To: <492336@nixpkgs.nixlore.dev>
References: <492336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492336/commits/f1058fdf675de7faa3f9af072de17f74d0d6f0e7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elegant-sddm/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elegant-sddm/package.nix b/pkgs/by-name/el/elegant-sddm/package.nix
index aba9e5b902c2..2698963acff5 100644
--- a/pkgs/by-name/el/elegant-sddm/package.nix
+++ b/pkgs/by-name/el/elegant-sddm/package.nix
@@ -27,7 +27,8 @@ stdenvNoCC.mkDerivation {
 
   dontWrapQtApps = true;
   propagatedBuildInputs = [
-    kdePackages.qt5compat
+    # avoid .dev outputs propagation
+    kdePackages.qt5compat.out
   ];
 
   installPhase = ''
