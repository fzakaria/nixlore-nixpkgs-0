From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sphinx-prompt: fix build
Date: Mon, 23 Feb 2026 18:41:25 +0000
Message-ID: <493404.patch.14348213153d@nixpkgs.nixlore.dev>
In-Reply-To: <493404@nixpkgs.nixlore.dev>
References: <493404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493404/commits/14348213153d8abf7920f6d78906da1437bfbfad
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-prompt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-prompt/default.nix b/pkgs/development/python-modules/sphinx-prompt/default.nix
index 25f1ef9c4b0d..ab71f1e4733e 100644
--- a/pkgs/development/python-modules/sphinx-prompt/default.nix
+++ b/pkgs/development/python-modules/sphinx-prompt/default.nix
@@ -30,6 +30,9 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+    # create the old sphinx-prompt directory for compatibility
+    # https://github.com/sbrunner/sphinx-prompt/issues/612
+    cp -r sphinx{_,-}prompt
   '';
 
   build-system = [
