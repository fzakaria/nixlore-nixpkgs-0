From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.tkinter: apply more hacks to fix tests again
Date: Wed, 19 Aug 2026 00:03:20 +0000
Message-ID: <554120.patch.c8e1c4d3433d@nixpkgs.nixlore.dev>
In-Reply-To: <554120@nixpkgs.nixlore.dev>
References: <554120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554120/commits/c8e1c4d3433d46d73cf0a54f8e6a9c70f9531eeb
X-GitHub-Login: isolatedwebappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 922901b1b561e7074b842d54a61a5e6de7300cf3)
---
 pkgs/development/python-modules/tkinter/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index 497a42e91c6c..78cf4fae1726 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -77,6 +77,10 @@ buildPythonPackage {
   preCheck = ''
     cd "$python_src"/Lib
     export HOME=$TMPDIR
+
+    # fix test that ignores PYTHONPATH and can't find tkinter
+    substituteInPlace test/support/script_helper.py \
+      --replace-fail "__cached_interp_requires_environment = None" "__cached_interp_requires_environment = True"
   ''
   + lib.optionalString (pythonAtLeast "3.13" && pythonOlder "3.15") ''
     # https://github.com/python/cpython/pull/143570
@@ -88,7 +92,7 @@ buildPythonPackage {
       test/test_tkinter/support.py \
         --replace-fail \
           "support.get_resource_value('wantobjects')" \
-          "0"
+          "1"
   '';
 
   checkPhase =
