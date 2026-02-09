From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] pylint-exit: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:51:06 +0000
Message-ID: <488549.patch.39b11114d255@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/39b11114d255c3f714eab5bab2147efca4644785
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pylint-exit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pylint-exit/package.nix b/pkgs/by-name/py/pylint-exit/package.nix
index 62aa1fe9a2c0..5a99780225ad 100644
--- a/pkgs/by-name/py/pylint-exit/package.nix
+++ b/pkgs/by-name/py/pylint-exit/package.nix
@@ -27,7 +27,7 @@ buildPythonApplication rec {
   buildInputs = [ m2r ];
 
   # setup.py reads its version from the TRAVIS_TAG environment variable
-  TRAVIS_TAG = version;
+  env.TRAVIS_TAG = version;
 
   checkPhase = ''
     ${python.interpreter} -m doctest pylint_exit.py
