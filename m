From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/82] libmongocrypt: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:27 +0000
Message-ID: <557451.patch.705c45b2125d@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/705c45b2125db9ef98b1b9d658acc0c44f66daee
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344162914
---
 pkgs/by-name/li/libmongocrypt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libmongocrypt/package.nix b/pkgs/by-name/li/libmongocrypt/package.nix
index 98efd633bdee..808c8b4d97e7 100644
--- a/pkgs/by-name/li/libmongocrypt/package.nix
+++ b/pkgs/by-name/li/libmongocrypt/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # fix build w/ glibc-2.44
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   nativeBuildInputs = [
     cmake
     pkg-config
