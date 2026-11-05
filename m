From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] ironcalc: switch pnpmDeps to fetcherVersion 5, update hash for pnpm 12.18
Date: Thu, 05 Nov 2026 18:53:23 +0000
Message-ID: <583739.patch.787c3274c42e@nixpkgs.nixlore.dev>
In-Reply-To: <583739@nixpkgs.nixlore.dev>
References: <583739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583739/commits/787c3274c42e3586ecc478f06c4ea6436847cea1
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
 pkgs/by-name/ir/ironcalc/nodejs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/nodejs.nix b/pkgs/by-name/ir/ironcalc/nodejs.nix
index 6082a1a13f9f..766052c10ad6 100644
--- a/pkgs/by-name/ir/ironcalc/nodejs.nix
+++ b/pkgs/by-name/ir/ironcalc/nodejs.nix
@@ -29,8 +29,8 @@ stdenv.mkDerivation {
   pnpmDeps = fetchPnpmDeps {
     inherit (ironcalc) src;
     pname = "ironcalc-nodejs";
-    hash = "sha256-WBISZTISqnti5MiI+/rECZw31YumSm7VPN+MYZNoS28=";
-    fetcherVersion = 4;
+    hash = "sha256-hVSsoYK+FE4vf7B7sYSeg5KHrFohuCNWlhqX4lkJJS4=";
+    fetcherVersion = 5;
     preInstall = ''
       cd bindings/nodejs
     '';
