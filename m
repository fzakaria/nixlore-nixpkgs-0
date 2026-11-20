From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vala: add pkgConfigModules/testMetaPkgConfig
Date: Fri, 20 Nov 2026 18:37:02 +0000
Message-ID: <590952.patch.6a7a1cd89023@nixpkgs.nixlore.dev>
In-Reply-To: <590952@nixpkgs.nixlore.dev>
References: <590952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590952/commits/6a7a1cd890230dc9e140f1fea84fee5ac8aa6558
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 127ec93d07c5..81eddfbf960d 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -19,6 +19,7 @@
   replaceVars,
   vala,
   gobject-introspection,
+  testers,
 }:
 
 let
@@ -112,6 +113,7 @@ let
           packageName = "vala";
           freeze = true;
         };
+        tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       };
 
       __structuredAttrs = true;
@@ -130,6 +132,12 @@ let
           lib.teams.gnome
           lib.teams.pantheon
         ];
+        pkgConfigModules = [
+          "vapigen"
+          "libvala-${lib.versions.majorMinor finalAttrs.version}"
+          "valadoc-${lib.versions.majorMinor finalAttrs.version}"
+          "vapigen-${lib.versions.majorMinor finalAttrs.version}"
+        ];
       };
     })
   );
