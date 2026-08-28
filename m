From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/82] zookeeper_mt: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:35 +0000
Message-ID: <557451.patch.a71a62a7b09b@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/a71a62a7b09bdf38ae96eb1d85778d969e98b4ef
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344217319
---
 pkgs/by-name/zo/zookeeper_mt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zo/zookeeper_mt/package.nix b/pkgs/by-name/zo/zookeeper_mt/package.nix
index 44dc1fdf8cd8..4d7d4eaf5986 100644
--- a/pkgs/by-name/zo/zookeeper_mt/package.nix
+++ b/pkgs/by-name/zo/zookeeper_mt/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "apache-${zookeeper.pname}-${version}/zookeeper-client/zookeeper-client-c";
 
+  # Fix build w/ glibc-2.44
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
