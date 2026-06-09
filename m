From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] obelisk: modernize derivation
Date: Tue, 09 Jun 2026 00:30:13 +0000
Message-ID: <529715.patch.18bf29f5519a@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/18bf29f5519a8e54782897299be6ee12491421d4
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obelisk/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ob/obelisk/package.nix b/pkgs/by-name/ob/obelisk/package.nix
index 5b1d2fb1d24d..98c6f67cd961 100644
--- a/pkgs/by-name/ob/obelisk/package.nix
+++ b/pkgs/by-name/ob/obelisk/package.nix
@@ -4,14 +4,15 @@
   ocamlPackages,
 }:
 
-ocamlPackages.buildDunePackage rec {
+ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "obelisk";
   version = "0.8.1";
+
   src = fetchFromGitHub {
     owner = "Lelio-Brun";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-JJ8k9/6awKZH87T9Ut8x/hlshiUI6sy2fZtY6x2dIIk=";
+    repo = "obelisk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JJ8k9/6awKZH87T9Ut8x/hlshiUI6sy2fZtY6x2dIIk=";
   };
 
   strictDeps = true;
@@ -26,4 +27,4 @@ ocamlPackages.buildDunePackage rec {
     maintainers = [ lib.maintainers.vbgl ];
     homepage = "https://github.com/Lelio-Brun/Obelisk";
   };
-}
+})
