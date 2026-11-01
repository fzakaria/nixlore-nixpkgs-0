From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astro-language-server: unpin node
Date: Sun, 01 Nov 2026 16:46:35 +0000
Message-ID: <581825.patch.f6b6724af07c@nixpkgs.nixlore.dev>
In-Reply-To: <581825@nixpkgs.nixlore.dev>
References: <581825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581825/commits/f6b6724af07c5e6f8c7bd83c08d28d53de44f9cb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node 22 will be removed soon as it will go end-of-life during release 26.11.

The issue mentioned in the comment seems to have been fixed.
---
 pkgs/by-name/as/astro-language-server/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
index 3420a5bd6ef2..5999b63bb708 100644
--- a/pkgs/by-name/as/astro-language-server/package.nix
+++ b/pkgs/by-name/as/astro-language-server/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   pnpm_11,
-  nodejs-slim_22,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
@@ -11,9 +10,7 @@
   fetchpatch2,
 }:
 let
-  # pnpm 11's bundled Node.js 24 has a libuv/kqueue bug on macOS, workaround copied from openclaw package
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
-
+  pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "astro-language-server";
