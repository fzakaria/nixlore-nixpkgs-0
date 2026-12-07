From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tkinter: fix for Py 3.15
Date: Mon, 07 Dec 2026 18:33:49 +0000
Message-ID: <598871.patch.50a1425b4cdf@nixpkgs.nixlore.dev>
In-Reply-To: <598871@nixpkgs.nixlore.dev>
References: <598871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598871/commits/50a1425b4cdf0d601811c3d6f1f511c6610e44e9
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode Deepseek-v4.1
---
 pkgs/development/python-modules/tkinter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index 18aa72705dd5..3664a36bd9ea 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -82,7 +82,7 @@ buildPythonPackage {
     substituteInPlace test/support/script_helper.py \
       --replace-fail "__cached_interp_requires_environment = None" "__cached_interp_requires_environment = True"
   ''
-  + lib.optionalString (pythonAtLeast "3.13" && pythonOlder "3.15") ''
+  + lib.optionalString (pythonAtLeast "3.13" && pythonOlder "3.16") ''
     # https://github.com/python/cpython/pull/143570
     # wantobject resources are only supported via libregrtest
     substituteInPlace \
