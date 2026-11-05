From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] bash-language-server: switch pnpmDeps to fetcherVersion 5, update hash for pnpm 12.18
Date: Thu, 05 Nov 2026 18:53:16 +0000
Message-ID: <583739.patch.af5f482d54e8@nixpkgs.nixlore.dev>
In-Reply-To: <583739@nixpkgs.nixlore.dev>
References: <583739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583739/commits/af5f482d54e8d450d7e080cc9bc3eba2a33d3426
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm 12.15.0 (pnpm/pnpm#17092) changed the store index format, so the
hash fetched with pnpm 12.9 no longer reproduces.

fetcherVersion 4 leaves pnpm's global virtual store (`v11/links`) in the
archived store. pnpm creates it on darwin only, so v4 hashes differ
between platforms. fetcherVersion 5 keeps it out.

Verified on x86_64-linux and aarch64-darwin.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ba/bash-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index dd20b316c122..e2410b9a7481 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -30,8 +30,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     pnpm = pnpm_12;
-    fetcherVersion = 4;
-    hash = "sha256-F5QfvN21SU4mJPZdc+Squ15yqdhvf6bvNueA4aZe06A=";
+    fetcherVersion = 5;
+    hash = "sha256-eJI8CjhFwHkrRZJ1xU9r+BmQFPs73QjbQUKrEbqp4So=";
   };
 
   nativeBuildInputs = [
