From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/36] tclPackages.mustache-tcl: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:24 +0000
Message-ID: <551143.patch.5a2ec5c88cd4@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/5a2ec5c88cd4298dd6aaac2be7b10aa4f45b0964
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/mu/mustache-tcl/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix b/pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix
index 0b8a253344de..364952c37ba9 100644
--- a/pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/mu/mustache-tcl/package.nix
@@ -5,14 +5,14 @@
   tcllib,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "mustache-tcl";
   version = "1.1.3.4";
 
   src = fetchFromGitHub {
     owner = "ianka";
     repo = "mustache.tcl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-apM57LEZ0Y9hXcEPWrKYOoTVtP5QSqiaQrjTHQc3pc4=";
   };
 
@@ -33,4 +33,4 @@ mkTclDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ nat-418 ];
   };
-}
+})
