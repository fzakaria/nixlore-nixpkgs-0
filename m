From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenvAdapters.keepDebugInfo: add Rust support
Date: Mon, 14 Jul 2025 17:22:38 +0000
Message-ID: <425148.patch.e653ef6c4e61@nixpkgs.nixlore.dev>
In-Reply-To: <425148@nixpkgs.nixlore.dev>
References: <425148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425148/commits/e653ef6c4e612f14ac948f5800bd85ea4d4dbc63
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the flags we use in the separateDebugInfo hook, plus
disabling optimisations in line with what we do for C.

This fixes e.g. enableDebugging amberol.
---
 pkgs/stdenv/adapters.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 0a0a40121f39..5c359014ba26 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -295,6 +295,7 @@ rec {
         dontStrip = true;
         env = (args.env or { }) // {
           NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " -ggdb -Og";
+          NIX_RUSTFLAGS = toString (args.env.NIX_RUSTFLAGS or "") + " -g -C opt-level=0 -C strip=none";
         };
       });
     });
