From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] avalanche-cli: enable structuredAttrs and fix startup with Go 1.27
Date: Mon, 23 Nov 2026 21:25:02 +0000
Message-ID: <592270.patch.f39335229e13@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/f39335229e1328b8f489abc58e0ce206b5202de4
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/av/avalanche-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
index 2ac2a328b11b..ed458574ce7b 100644
--- a/pkgs/by-name/av/avalanche-cli/package.nix
+++ b/pkgs/by-name/av/avalanche-cli/package.nix
@@ -13,6 +13,8 @@
   nix-update-script,
 }:
 buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "avalanche-cli";
   version = "1.9.7";
 
@@ -31,6 +33,9 @@ buildGoModule (finalAttrs: {
     # https://github.com/bnb-chain/bsc/issues/1521
     CGO_CFLAGS = "-O -D__BLST_PORTABLE__";
     CGO_CFLAGS_ALLOW = "-O -D__BLST_PORTABLE__";
+
+    # The bundled avalanchego version panics decoding genesis checkpoints with Go 1.27's JSON implementation.
+    GOEXPERIMENT = "nojsonv2";
   };
 
   ldflags = [
