From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tclPackages.expect: use tclRequiresCheck
Date: Mon, 16 Mar 2026 17:22:46 +0000
Message-ID: <500462.patch.dcc17ba988a0@nixpkgs.nixlore.dev>
In-Reply-To: <500462@nixpkgs.nixlore.dev>
References: <500462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500462/commits/dcc17ba988a0e1b6abc651d709c168e84e8af52d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ex/expect/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
index a30305b890b7..868a64cdfd3e 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
@@ -62,6 +62,8 @@ tcl.mkTclDerivation rec {
     ${lib.optionalString stdenv.hostPlatform.isDarwin "tclWrapperArgs+=(--prefix DYLD_LIBRARY_PATH : $out/lib/expect${version})"}
   '';
 
+  tclRequiresCheck = [ "Expect" ];
+
   outputs = [
     "out"
     "dev"
