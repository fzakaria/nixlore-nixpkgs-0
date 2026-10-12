From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.jupyterhub: 5.5.0 -> 6.0.1
Date: Mon, 12 Oct 2026 20:38:19 +0000
Message-ID: <573357.patch.47eebdaa7ccc@nixpkgs.nixlore.dev>
In-Reply-To: <573357@nixpkgs.nixlore.dev>
References: <573357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573357/commits/47eebdaa7ccc2c14031d2b803962591a4da0e65d
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog: https://github.com/jupyterhub/jupyterhub/blob/6.0.1/docs/source/reference/changelog.md
---
 .../python-modules/jupyterhub/default.nix           | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index af2444aad497..823406ff876c 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -15,6 +15,8 @@
   setuptools-scm,
 
   # dependencies
+  aiodns,
+  aiohttp,
   alembic,
   certipy,
   idna,
@@ -51,7 +53,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyterhub";
-  version = "5.5.0";
+  version = "6.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -59,12 +61,12 @@ buildPythonPackage (finalAttrs: {
     owner = "jupyterhub";
     repo = "jupyterhub";
     tag = finalAttrs.version;
-    hash = "sha256-BDU0RP6NRRnSZelRadhvSm2mfsuewyMwpcRlDBPDC0E=";
+    hash = "sha256-/TBlaruXeMbi8fK9mQ0QHeckwt6i1eKNufP4iauXvXM=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-64FRdLHBpnywpCLjsMoXmWp/tK00+QwNIR9yAoQFIbg=";
+    hash = "sha256-BDyS0/mTgavH/6QlqPGkllSki5c2eUwoGbV7CyMKL5U=";
   };
 
   postPatch = ''
@@ -90,6 +92,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    aiodns
+    aiohttp
     alembic
     certipy
     idna
@@ -141,6 +145,7 @@ buildPythonPackage (finalAttrs: {
     "test_valid_events"
     "test_invalid_events"
     "test_user_group_roles"
+    "test_unix_socket_proxy"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Server connection times out under load on Darwin
@@ -185,5 +190,7 @@ buildPythonPackage (finalAttrs: {
       # E   OSError: dlopen(/nix/store/43zml0mlr17r5jsagxr00xxx91hz9lky-openpam-20170430/lib/libpam.so, 6): image not found
       # lib.systems.inspect.patterns.isDarwin
     ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "jupyter" finalAttrs.version;
+    mainProgram = "jupyterhub";
   };
 })
