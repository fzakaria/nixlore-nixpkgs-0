From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.aioresponses: fix DeprecationWarning
Date: Wed, 04 Mar 2026 06:04:40 +0000
Message-ID: <496488.patch.16a3ce8d1b40@nixpkgs.nixlore.dev>
In-Reply-To: <496488@nixpkgs.nixlore.dev>
References: <496488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496488/commits/16a3ce8d1b40b3b873d071fa052da4009cf729d2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests of e.g. aiohasupervisor previously failed with

    DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
---
 pkgs/development/python-modules/aioresponses/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 73c1e562bf23..e3ec08c122ce 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -25,6 +25,12 @@ buildPythonPackage rec {
     hash = "sha256-uGHN/l3FjzuK+sewppc9XXsstgjdD2JT0WuO6Or23xE=";
   };
 
+  postPatch = ''
+    # https://github.com/pnuckowski/aioresponses/pull/278
+    substituteInPlace aioresponses/core.py \
+      --replace-fail asyncio.iscoroutinefunction inspect.iscoroutinefunction
+  '';
+
   nativeBuildInputs = [
     pbr
     setuptools
