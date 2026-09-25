From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.runs: modernize
Date: Fri, 25 Sep 2026 03:50:17 +0000
Message-ID: <566706.patch.9905e0a7945e@nixpkgs.nixlore.dev>
In-Reply-To: <566706@nixpkgs.nixlore.dev>
References: <566706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566706/commits/9905e0a7945eb2e0f1f10776b3e3ef63faa527a8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/runs/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/runs/default.nix b/pkgs/development/python-modules/runs/default.nix
index 22903d5d18cd..c6f28620150b 100644
--- a/pkgs/development/python-modules/runs/default.nix
+++ b/pkgs/development/python-modules/runs/default.nix
@@ -8,15 +8,17 @@
   tdir,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "runs";
   version = "1.2.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "rec";
     repo = "runs";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-aEamhXr3C+jYDzQGzcmGFyl5oEtovxlNacFM08y0ZEk=";
   };
 
@@ -39,8 +41,8 @@ buildPythonPackage rec {
   meta = {
     description = "Run a block of text as a subprocess";
     homepage = "https://github.com/rec/runs";
-    changelog = "https://github.com/rec/runs/blob/${src.rev}/CHANGELOG";
+    changelog = "https://github.com/rec/runs/blob/v${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
