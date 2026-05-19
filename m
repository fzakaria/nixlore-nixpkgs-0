From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obelisk: modernize derivation
Date: Tue, 19 May 2026 21:47:24 +0000
Message-ID: <522078.patch.ad6f2b7e625f@nixpkgs.nixlore.dev>
In-Reply-To: <522078@nixpkgs.nixlore.dev>
References: <522078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522078/commits/ad6f2b7e625fb74fae52dc775f915007e48c15c4
X-GitHub-Login: guylamar2006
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
