From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog_trace: 1.16.0 -> 1.19.2
Date: Thu, 07 May 2026 15:43:01 +0000
Message-ID: <517733.patch.459a13da1b21@nixpkgs.nixlore.dev>
In-Reply-To: <517733@nixpkgs.nixlore.dev>
References: <517733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517733/commits/459a13da1b21e10f1c4dc1efef13405dfbbe9b16
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/php-packages/datadog_trace/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index 72cff19d2bec..65c638296593 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -8,24 +8,25 @@
   rustPlatform,
   curl,
   pcre2,
+  valgrind,
   libiconv,
 }:
 
 buildPecl rec {
   pname = "ddtrace";
-  version = "1.16.0";
+  version = "1.19.2";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-o9g0PT/EbBlB9h2FGyYJsKoNUcJIhGR0hv3owztcvcw=";
+    hash = "sha256-pfhoj5a+kUVOuMnAHgL2s05Pcc6uhlTcp2t5aj1eJ0E=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-vcM+iLpJiIxMqw/Xgq4E3hbY77+H1T1UkdJpUOO6dmo=";
+    hash = "sha256-Onkkea1xntfSKVr2aoCy1Z9wGIdv/L7HRh7LGxv738M=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-O2";
@@ -48,6 +49,9 @@ buildPecl rec {
     curl
     pcre2
   ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    valgrind
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
   ];
