From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.mkTclDerivation: fix clobbering of env
Date: Wed, 18 Feb 2026 23:05:43 +0000
Message-ID: <491904.patch.1f45d12a2edf@nixpkgs.nixlore.dev>
In-Reply-To: <491904@nixpkgs.nixlore.dev>
References: <491904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491904/commits/1f45d12a2edf755290efa845cfe2f291b41b34f2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/mk-tcl-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
index 3a61d556837f..55da68361071 100644
--- a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
+++ b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
@@ -57,7 +57,10 @@ let
         ];
         propagatedBuildInputs = propagatedBuildInputs ++ [ tcl ];
 
-        env.TCLSH = "${getBin tcl}/bin/tclsh";
+        env = {
+          TCLSH = "${getBin tcl}/bin/tclsh";
+        }
+        // (attrs.env or { });
 
         # Run tests after install, at which point we've done all TCLLIBPATH setup
         doCheck = false;
