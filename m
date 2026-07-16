From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: fix cross build
Date: Thu, 16 Jul 2026 11:23:11 +0000
Message-ID: <542539.patch.4f116ee1e497@nixpkgs.nixlore.dev>
In-Reply-To: <542539@nixpkgs.nixlore.dev>
References: <542539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542539/commits/4f116ee1e497d1b2f09195a75739ac974a66d8e6
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbedtls/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mb/mbedtls/generic.nix b/pkgs/by-name/mb/mbedtls/generic.nix
index fb3e445249a6..b74fe03e288e 100644
--- a/pkgs/by-name/mb/mbedtls/generic.nix
+++ b/pkgs/by-name/mb/mbedtls/generic.nix
@@ -5,6 +5,7 @@
   hash,
   patches ? [ ],
   fetchFromGitHub,
+  buildPackages,
 
   cmake,
   ninja,
@@ -87,6 +88,10 @@ stdenv.mkDerivation rec {
     "-DCMAKE_C_FLAGS=-fzero-init-padding-bits=unions"
   ];
 
+  env = lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
+    HOSTCC = lib.getExe buildPackages.stdenv.cc;
+  };
+
   doCheck = true;
 
   # Parallel checking causes test failures
