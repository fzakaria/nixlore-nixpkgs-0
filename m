From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sideswap.lib: fix build by supplying aws-lc
Date: Sat, 05 Dec 2026 23:28:02 +0000
Message-ID: <598132.patch.77da0b680bc7@nixpkgs.nixlore.dev>
In-Reply-To: <598132@nixpkgs.nixlore.dev>
References: <598132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598132/commits/77da0b680bc7b241c27438629794df0a996fec12
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/570938
---
 pkgs/by-name/si/sideswap/libsideswap-client.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sideswap/libsideswap-client.nix b/pkgs/by-name/si/sideswap/libsideswap-client.nix
index de4628f483fb..0000737728f9 100644
--- a/pkgs/by-name/si/sideswap/libsideswap-client.nix
+++ b/pkgs/by-name/si/sideswap/libsideswap-client.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  aws-lc,
   systemd,
   protobuf,
 }:
@@ -29,7 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     protobuf
   ];
-  buildInputs = [ systemd ];
+  buildInputs = [
+    aws-lc
+    systemd
+  ];
 
   cargoBuildFlags = [
     "--package"
