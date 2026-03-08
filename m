From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] sbomnix: use finalAttrs pattern
Date: Sun, 08 Mar 2026 19:44:38 +0000
Message-ID: <497999.patch.5f7c17da30ce@nixpkgs.nixlore.dev>
In-Reply-To: <497999@nixpkgs.nixlore.dev>
References: <497999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497999/commits/5f7c17da30ceac97304e833df2171c4d5129b17c
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbomnix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbomnix/package.nix b/pkgs/by-name/sb/sbomnix/package.nix
index d444cd44d110..74b432f452cf 100644
--- a/pkgs/by-name/sb/sbomnix/package.nix
+++ b/pkgs/by-name/sb/sbomnix/package.nix
@@ -8,7 +8,7 @@
   python3,
   vulnix,
 }:
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sbomnix";
   version = "1.7.4";
   pyproject = true;
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "tiiuae";
     repo = "sbomnix";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-s7mmtbELRcl/7ab5A3fU7f8m4rIm+mBLmXMeYHa7/n4=";
 
     # Remove documentation as it contains references to nix store
@@ -78,4 +78,4 @@ python3.pkgs.buildPythonApplication rec {
     ];
     mainProgram = "sbomnix";
   };
-}
+})
