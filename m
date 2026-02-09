From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.mkTclDerivation: move TCLSH into env
Date: Mon, 09 Feb 2026 10:13:38 +0000
Message-ID: <488683.patch.db42568b834a@nixpkgs.nixlore.dev>
In-Reply-To: <488683@nixpkgs.nixlore.dev>
References: <488683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488683/commits/db42568b834a6315ebe17c69391ae46ceda739ce
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/mk-tcl-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
index aae8369cab20..3a61d556837f 100644
--- a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
+++ b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
@@ -57,7 +57,7 @@ let
         ];
         propagatedBuildInputs = propagatedBuildInputs ++ [ tcl ];
 
-        TCLSH = "${getBin tcl}/bin/tclsh";
+        env.TCLSH = "${getBin tcl}/bin/tclsh";
 
         # Run tests after install, at which point we've done all TCLLIBPATH setup
         doCheck = false;
