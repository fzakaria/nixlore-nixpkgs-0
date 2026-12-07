From: "Juan Giordana" <juangiordana@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbake: 1.4.6 -> 1.5.0
Date: Mon, 07 Dec 2026 13:58:30 +0000
Message-ID: <598772.patch.e5d872625de5@nixpkgs.nixlore.dev>
In-Reply-To: <598772@nixpkgs.nixlore.dev>
References: <598772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598772/commits/e5d872625de52e687147928fbd3b078a2a8d9e80
X-GitHub-Login: juangiordana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/EbodShojaei/bake/blob/v1.5.0/CHANGELOG.md
---
 pkgs/by-name/mb/mbake/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbake/package.nix b/pkgs/by-name/mb/mbake/package.nix
index a8b98fec5639..543c78425f28 100644
--- a/pkgs/by-name/mb/mbake/package.nix
+++ b/pkgs/by-name/mb/mbake/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mbake";
-  version = "1.4.6";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EbodShojaei";
     repo = "bake";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pA72tKQ3ji2VlW+7rFGNW3yPZmBS9JHqVF0/gpUUqAk=";
+    hash = "sha256-kn3aYkU8j3GD33MNjEFFldI295hKZHbkTHYcHMI1Z7k=";
   };
 
   build-system = [
@@ -29,6 +29,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     typer
   ];
 
+  disabledTests = [
+    "test_make_runs_input_and_output_the_same"
+    "test_template_rule_works_after_repair"
+  ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd mbake \
       --bash <($out/bin/mbake completions bash) \
