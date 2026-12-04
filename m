From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] pkgsi686Linux.python3Packages.dnspython: skip a test
Date: Fri, 04 Dec 2026 11:45:26 +0000
Message-ID: <597473.patch.e811f2ec9260@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/e811f2ec9260976cd1b0c7a500e407a111872ed9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114526.aj9Znxb7ptJYfTbG-Sv3mPy9FqdbyoOn0C1RshuFtoM@z>

https://hydra.nixos.org/build/355683355/step/3/log/tail
I don't think it makes sense to stop on this one;
with 32-bit OS time, some things will be wrong, naturally.

(cherry picked from commit c0fef9db09ff435ec8111432694ab522f0b6af45)
---
 pkgs/development/python-modules/dnspython/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index 77fac35a27ec..d9c01998c3a5 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   aioquic,
   buildPythonPackage,
@@ -48,7 +49,8 @@ buildPythonPackage rec {
     # dns.exception.SyntaxError: protocol not found
     "test_misc_good_WKS_text"
     "test_wks_bounds"
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.is32bit "test_valid_signature_calendar_time";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
