From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.optype: relax uv_build dep
Date: Mon, 02 Nov 2026 22:32:27 +0000
Message-ID: <582437.patch.8be7184020a2@nixpkgs.nixlore.dev>
In-Reply-To: <582437@nixpkgs.nixlore.dev>
References: <582437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582437/commits/8be7184020a250b23baa0f875c07571627b5155f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optype/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/optype/default.nix b/pkgs/development/python-modules/optype/default.nix
index e1ab31376f88..881ae849e15f 100644
--- a/pkgs/development/python-modules/optype/default.nix
+++ b/pkgs/development/python-modules/optype/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace tests/numpy/test_any_array.py \
       --replace-fail "np.timedelta64(0)" "np.timedelta64(0, \"s\")"
+    sed -i 's/uv_build[<>=0-9.,]*[0-9]/uv_build/g' pyproject.toml
   '';
 
   build-system = [
