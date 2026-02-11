From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python314Packages.pscript: fix build
Date: Wed, 11 Feb 2026 11:09:41 +0000
Message-ID: <489386.patch.a55a53d9a124@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/a55a53d9a124299c1fd3d6e56a5f71b379af2cb9
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pscript/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pscript/default.nix b/pkgs/development/python-modules/pscript/default.nix
index 542339c6caef..73fa29f5748d 100644
--- a/pkgs/development/python-modules/pscript/default.nix
+++ b/pkgs/development/python-modules/pscript/default.nix
@@ -19,6 +19,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-pqjig3dFJ4zfpor6TT6fiBMS7lAtJE/bAYbzl46W/YY=";
   };
 
+  postPatch = ''
+    # https://github.com/flexxui/pscript/pull/77
+    substituteInPlace pscript/commonast.py \
+      --replace-fail "ast.Ellipsis" "ast.Constant"
+  '';
+
   build-system = [ flit-core ];
 
   nativeCheckInputs = [
