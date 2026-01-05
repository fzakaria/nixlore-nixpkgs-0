From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.orbax-checkpoint: update dependencies
Date: Mon, 05 Jan 2026 21:30:58 +0000
Message-ID: <477283.patch.e75b7a732a9f@nixpkgs.nixlore.dev>
In-Reply-To: <477283@nixpkgs.nixlore.dev>
References: <477283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477283/commits/e75b7a732a9f41de7fa7236e7a90128efb9d8ea2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/orbax-checkpoint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 2a367a350d93..e29883c9d3aa 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -12,7 +12,6 @@
   aiofiles,
   etils,
   humanize,
-  importlib-resources,
   jax,
   msgpack,
   nest-asyncio,
@@ -57,7 +56,6 @@ buildPythonPackage rec {
     aiofiles
     etils
     humanize
-    importlib-resources
     jax
     msgpack
     nest-asyncio
@@ -68,7 +66,9 @@ buildPythonPackage rec {
     simplejson
     tensorstore
     typing-extensions
-  ];
+  ]
+  ++ etils.optional-dependencies.epath
+  ++ etils.optional-dependencies.epy;
 
   nativeCheckInputs = [
     chex
