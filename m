From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ili2c: mark broken
Date: Sat, 28 Nov 2026 09:21:29 +0000
Message-ID: <594519.patch.ce035d8841fe@nixpkgs.nixlore.dev>
In-Reply-To: <594519@nixpkgs.nixlore.dev>
References: <594519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594519/commits/ce035d8841fe6fae1d682905dc25f67b42717ac7
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ili2c/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/il/ili2c/package.nix b/pkgs/by-name/il/ili2c/package.nix
index 9af57e9e73b0..bc04dd531655 100644
--- a/pkgs/by-name/il/ili2c/package.nix
+++ b/pkgs/by-name/il/ili2c/package.nix
@@ -67,5 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     teams = [ lib.teams.geospatial ];
     platforms = lib.platforms.unix;
     mainProgram = "ili2c";
+    # current version is broken
+    # newer version works with gradle, but only <= v7
+    # so we need an upstream patch to make it work with current nixpkgs
+    broken = true;
   };
 })
