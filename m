From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] omnissa-horizon-client: switch to libxml2_13 that has patches for 5 CVEs
Date: Fri, 22 Aug 2025 22:43:34 +0000
Message-ID: <436007.patch.948d12e6ca1f@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/948d12e6ca1fefc5ea64962fea458b96238d229b
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../om/omnissa-horizon-client/package.nix       | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index f33afecb0e96..5521d5bebcec 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -114,22 +114,7 @@ let
           xorg.libXScrnSaver
           xorg.libXtst
           zlib
-
-          # c.f. https://github.com/NixOS/nixpkgs/pull/418543
-          (libxml2.overrideAttrs (oldAttrs: rec {
-            version = "2.13.8";
-            src = fetchurl {
-              url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
-              hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
-            };
-            meta = oldAttrs.meta // {
-              knownVulnerabilities = oldAttrs.meta.knownVulnerabilities or [ ] ++ [
-                "CVE-2025-49794"
-                "CVE-2025-49796"
-                "CVE-2025-6021"
-              ];
-            };
-          }))
+          libxml2_13
 
           (writeTextDir "etc/omnissa/config" configText)
         ];
