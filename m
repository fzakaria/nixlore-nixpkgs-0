From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: use system aws-lc
Date: Tue, 03 Nov 2026 02:17:32 +0000
Message-ID: <582517.patch.16fa2e582079@nixpkgs.nixlore.dev>
In-Reply-To: <582517@nixpkgs.nixlore.dev>
References: <582517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582517/commits/16fa2e5820792ed2194a269c6f3aad663fe6f06c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including aws-lc. this
fixes the build on current staging-next.

https://hydra.nixos.org/build/351870378
---
 pkgs/by-name/gl/gleam/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 5c23929799e4..32537f95839b 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   git,
   pkg-config,
+  aws-lc,
   beamPackages,
   nodejs,
   bun,
@@ -31,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
+  buildInputs = [ aws-lc ];
+
   nativeCheckInputs = [
     # used by several tests
     git
