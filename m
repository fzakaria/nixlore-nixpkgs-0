From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unit: fix build with OpenSSL 3.6
Date: Fri, 07 Nov 2025 07:47:05 +0000
Message-ID: <459395.patch.1941f1564e4a@nixpkgs.nixlore.dev>
In-Reply-To: <459395@nixpkgs.nixlore.dev>
References: <459395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459395/commits/1941f1564e4af67fa4d21c003fbaebd8890a4544
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/un/unit/package.nix b/pkgs/by-name/un/unit/package.nix
index eb3841fbac71..7262caef8a9a 100644
--- a/pkgs/by-name/un/unit/package.nix
+++ b/pkgs/by-name/un/unit/package.nix
@@ -75,6 +75,11 @@ stdenv.mkDerivation rec {
     ${optionalString withPerl "./configure perl   --module=perl     --perl=${perl}/bin/perl"}
   '';
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    # 'EVP_PKEY_asn1_find_str' is deprecated since OpenSSL 3.6
+    "-Wno-error=deprecated-declarations"
+  ];
+
   passthru.tests = {
     unit-perl = nixosTests.unit-perl;
     unit-php = nixosTests.unit-php;
