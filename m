From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/82] loudmouth: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:12 +0000
Message-ID: <557451.patch.d80776b6f10d@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/d80776b6f10dad03d77cc94271399c0001cc8925
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344166707
---
 pkgs/by-name/lo/loudmouth/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/loudmouth/package.nix b/pkgs/by-name/lo/loudmouth/package.nix
index 91155e474d41..a64d6e61f16a 100644
--- a/pkgs/by-name/lo/loudmouth/package.nix
+++ b/pkgs/by-name/lo/loudmouth/package.nix
@@ -20,7 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--with-ssl=openssl" ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=deprecated-declarations"
+    "-Wno-error=discarded-qualifiers"
+  ];
 
   propagatedBuildInputs = [
     openssl
