From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] h2o: remove withVendoredCACert
Date: Fri, 06 Nov 2026 08:22:08 +0000
Message-ID: <583917.patch.3ccba5f7ec19@nixpkgs.nixlore.dev>
In-Reply-To: <583917@nixpkgs.nixlore.dev>
References: <583917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583917/commits/3ccba5f7ec1960b0b27feb434d4391a70ec3acab
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index bb4d6379915e..7f516d5bafe0 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -23,7 +23,6 @@
   liburing,
   withZstandard ? true,
   zstd,
-  withVendoredCACert ? false,
   nixosTests,
 }:
 
@@ -88,8 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     wrapProgram "$out/bin/h2olog" \
         --set "PERL5LIB" "$PERL5LIB"
-  ''
-  + lib.optionalString (!withVendoredCACert) ''
+
+    # Always use provided CA certs & not the one bundled with H2O
     rm $out/share/h2o/ca-bundle.crt
     ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/h2o/ca-bundle.crt
   '';
