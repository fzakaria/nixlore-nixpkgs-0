From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] signal-desktop: build sqlcipher with Rust 1.97
Date: Thu, 01 Oct 2026 16:40:34 +0000
Message-ID: <569086.patch.47b2d3df3e35@nixpkgs.nixlore.dev>
In-Reply-To: <569086@nixpkgs.nixlore.dev>
References: <569086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569086/commits/47b2d3df3e352b6d1105c3df1e4c8cfc7a9d0fdc
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update used Rust 1.97 on master, while release-26.05 defaults to Rust 1.95.

Assisted-by: GPT-5.6 Sol
---
 pkgs/by-name/si/signal-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 95604305a4f2..86e080410ce5 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -11,6 +11,7 @@
   pnpmBuildHook,
   electron_43,
   python3,
+  rustPackages_1_97,
   makeWrapper,
   callPackage,
   fetchFromGitHub,
@@ -39,6 +40,7 @@ let
   libsignal-node = callPackage ./libsignal-node.nix { inherit nodejs; };
   signal-sqlcipher = callPackage ./signal-sqlcipher.nix {
     pnpm = pnpm_10;
+    inherit (rustPackages_1_97) cargo rustPlatform;
     inherit nodejs;
   };
 
