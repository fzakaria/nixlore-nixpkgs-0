From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] unityhub: switch to libxml2_13 that has patches for 5 CVEs
Date: Fri, 22 Aug 2025 22:43:33 +0000
Message-ID: <436007.patch.1a18663bf45e@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/1a18663bf45ed72b93778bc47f866e179e75f577
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index ab7dd5b92db9..f6462328da7c 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -96,18 +96,7 @@ stdenv.mkDerivation rec {
         xorg.libXcursor
         glib
         gdk-pixbuf
-        (libxml2.overrideAttrs (oldAttrs: rec {
-          version = "2.13.8";
-          src = fetchurl {
-            url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
-            hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
-          };
-          meta = oldAttrs.meta // {
-            knownVulnerabilities = oldAttrs.meta.knownVulnerabilities or [ ] ++ [
-              "CVE-2025-6021"
-            ];
-          };
-        }))
+        libxml2_13
         zlib
         clang
         git # for git-based packages in unity package manager
