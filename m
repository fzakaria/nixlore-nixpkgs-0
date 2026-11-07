From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] anytype-cli: fix build
Date: Sat, 07 Nov 2026 06:02:43 +0000
Message-ID: <584296.patch.177aca2d524c@nixpkgs.nixlore.dev>
In-Reply-To: <584296@nixpkgs.nixlore.dev>
References: <584296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584296/commits/177aca2d524c6343b1ab35f81d4e1d5917102bfc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anytype-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
index 2008d77a38e8..f1b8e770e8e2 100644
--- a/pkgs/by-name/an/anytype-cli/package.nix
+++ b/pkgs/by-name/an/anytype-cli/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   tantivy-go,
+  zstd,
   versionCheckHook,
   nix-update-script,
 }:
@@ -25,6 +26,9 @@ buildGoModule (finalAttrs: {
   env.CGO_ENABLED = 1;
   env.CGO_LDFLAGS = "-L${tantivy-go}/lib";
 
+  buildInputs = [ zstd ];
+  env.NIX_LDFLAGS = "-lzstd";
+
   ldflags = [
     "-s"
     "-X github.com/anyproto/anytype-cli/core.Version=v${finalAttrs.version}"
