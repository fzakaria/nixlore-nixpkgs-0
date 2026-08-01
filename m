From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: fix cross build
Date: Sat, 01 Aug 2026 22:46:33 +0000
Message-ID: <548252.patch.52c120aeca32@nixpkgs.nixlore.dev>
In-Reply-To: <548252@nixpkgs.nixlore.dev>
References: <548252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548252/commits/52c120aeca3277e79aa6cf76599a3715a460f002
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f116ee1e497d1b2f09195a75739ac974a66d8e6)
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
