From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tclPackages.tcltls: use tclRequiresCheck
Date: Mon, 16 Mar 2026 17:22:49 +0000
Message-ID: <500462.patch.ef4315efe9f1@nixpkgs.nixlore.dev>
In-Reply-To: <500462@nixpkgs.nixlore.dev>
References: <500462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500462/commits/ef4315efe9f18f8d69f5cb5ff94fbdd602936b78
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
index f5f2d99b284d..02621ea9a8c3 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
@@ -20,6 +20,8 @@ mkTclDerivation rec {
     "--with-ssl-dir=${openssl.dev}"
   ];
 
+  tclRequiresCheck = [ "tls" ];
+
   meta = {
     homepage = "https://core.tcl-lang.org/tcltls/index";
     description = "OpenSSL / RSA-bsafe Tcl extension";
