From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] libsndfile: disable doCheck
Date: Mon, 09 Feb 2026 21:55:59 +0000
Message-ID: <488875.patch.b9a72ff5219f@nixpkgs.nixlore.dev>
In-Reply-To: <488875@nixpkgs.nixlore.dev>
References: <488875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488875/commits/b9a72ff5219f873630bd34267ec57e0730b3f722
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incompatible with libopus >= 1.6.0
---
 pkgs/by-name/li/libsndfile/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsndfile/package.nix b/pkgs/by-name/li/libsndfile/package.nix
index 4884e3480e49..34c1adcacc04 100644
--- a/pkgs/by-name/li/libsndfile/package.nix
+++ b/pkgs/by-name/li/libsndfile/package.nix
@@ -80,7 +80,8 @@ stdenv.mkDerivation rec {
   # Needed on Darwin.
   NIX_CFLAGS_LINK = "-logg -lvorbis";
 
-  doCheck = true;
+  # Broken with libopus >= 1.6.0
+  doCheck = false;
   preCheck = ''
     patchShebangs tests/test_wrapper.sh tests/pedantic-header-test.sh
 
