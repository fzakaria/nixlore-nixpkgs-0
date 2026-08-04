From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycep-parser: add pyprojectVersionPatchHook
Date: Tue, 04 Aug 2026 08:33:51 +0000
Message-ID: <549060.patch.a538cc03ea47@nixpkgs.nixlore.dev>
In-Reply-To: <549060@nixpkgs.nixlore.dev>
References: <549060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549060/commits/a538cc03ea477b36a60ab2f21914bac286f9106d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycep-parser/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pycep-parser/default.nix b/pkgs/development/python-modules/pycep-parser/default.nix
index cf875dd05a86..775fb4a3a335 100644
--- a/pkgs/development/python-modules/pycep-parser/default.nix
+++ b/pkgs/development/python-modules/pycep-parser/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lark,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   regex,
   typing-extensions,
@@ -30,6 +31,8 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "uv_build~=0.9.0" "uv_build"
   '';
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   pythonRelaxDeps = [ "regex" ];
 
   dependencies = [
