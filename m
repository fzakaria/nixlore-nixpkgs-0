From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mako: fix compat with pygments 2.21.0
Date: Sun, 23 Aug 2026 00:29:59 +0000
Message-ID: <555561.patch.8bcfd91d082d@nixpkgs.nixlore.dev>
In-Reply-To: <555561@nixpkgs.nixlore.dev>
References: <555561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555561/commits/8bcfd91d082d810ef53ae9fd3a3379bf8abf92f0
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mako/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/mako/default.nix b/pkgs/development/python-modules/mako/default.nix
index afa028ceddfc..2aaa2aa96fee 100644
--- a/pkgs/development/python-modules/mako/default.nix
+++ b/pkgs/development/python-modules/mako/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   isPyPy,
 
   # build-system
@@ -32,6 +33,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-vVjCn1UaxflEiWp1GRra1aU7GUVGDvIgRXt5E4+lESU=";
   };
 
+  patches = [
+    # https://github.com/sqlalchemy/mako/issues/440
+    (fetchpatch2 {
+      name = "pygments-2.21.0-compat.patch";
+      url = "https://github.com/sqlalchemy/mako/commit/411b4ac6cf054e61a8fb44c236990fda1e41ade4.patch?full_index=1";
+      hash = "sha256-dQk3Qmi42rwX6ZTYXycict21ZcRJC4dPQaSTg8Vjzug=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'tag-build = "dev"' ""
