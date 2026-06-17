From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.yamlloader: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:52:07 +0000
Message-ID: <532778.patch.5f0ee842597f@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/5f0ee842597f22dcf06e1e4643457295de0b740e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yamlloader/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
index 82ed1b8cee62..99c300aa96bc 100644
--- a/pkgs/development/python-modules/yamlloader/default.nix
+++ b/pkgs/development/python-modules/yamlloader/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   pyyaml,
   hypothesis,
@@ -26,6 +27,10 @@ buildPythonPackage rec {
     hatchling
   ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [ pyyaml ];
 
   nativeCheckInputs = [
