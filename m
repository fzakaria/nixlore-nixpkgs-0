From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.vdirsyncer: update dependencies
Date: Thu, 09 Jul 2026 02:46:59 +0000
Message-ID: <539799.patch.f3095ca9140a@nixpkgs.nixlore.dev>
In-Reply-To: <539799@nixpkgs.nixlore.dev>
References: <539799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539799/commits/f3095ca9140a5405b35340848cce42f47a21406f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vdirsyncer/default.nix          | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 2b31b2e4b0f7..21759bfb6a85 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -5,17 +5,12 @@
   fetchpatch,
   click,
   click-log,
-  click-threading,
-  requests-toolbelt,
   requests,
-  atomicwrites,
   hypothesis,
   pytestCheckHook,
   pytest-cov-stub,
-  pytest-subtesthack,
   setuptools,
   setuptools-scm,
-  wheel,
   aiostream,
   aiohttp-oauthlib,
   aiohttp,
@@ -42,22 +37,21 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    atomicwrites
     click
     click-log
-    click-threading
     requests
-    requests-toolbelt
     aiostream
     aiohttp
-    aiohttp-oauthlib
   ];
 
+  optional-dependencies = {
+    google = [ aiohttp-oauthlib ];
+  };
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
     pytest-cov-stub
-    pytest-subtesthack
     pytest-asyncio
     trustme
     aioresponses
