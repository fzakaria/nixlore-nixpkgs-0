From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] cf: switch pnpmDeps to fetcherVersion 5, update hash for pnpm 12.18
Date: Thu, 05 Nov 2026 18:53:17 +0000
Message-ID: <583739.patch.8470f01dcb6e@nixpkgs.nixlore.dev>
In-Reply-To: <583739@nixpkgs.nixlore.dev>
References: <583739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583739/commits/8470f01dcb6e4ae3cb5cf2493d2493ee1f7f3075
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm 12.15.0 (pnpm/pnpm#17092) changed the store index format, so the
hash fetched with pnpm 12.9 no longer reproduces.

fetcherVersion 4 leaves pnpm's global virtual store (`v11/links`) in the
archived store. pnpm creates it on darwin only, so v4 hashes differ
between platforms. fetcherVersion 5 keeps it out.

Verified on aarch64-darwin only: the pkg.pr.new dependency could not be
fetched on the x86_64-linux builder used for the other packages.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cf/cf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index 23d710d40b55..a10c14de92d3 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -41,10 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     pnpm = pnpm_12;
-    fetcherVersion = 4;
+    fetcherVersion = 5;
     # Avoid pnpm's macOS clone probe leaving v11/links in the dependency archive.
     pnpmInstallFlags = [ "--package-import-method=copy" ];
-    hash = "sha256-NoNkfM9K7S4CaizUtEUh6bpgwkWIFfIMaG4gC5RqFYM=";
+    hash = "sha256-gyhNC7kxb6cBZNtLaVqDqfRUUlhCsuu0X/t1k4hzD6Y=";
   };
 
   nativeBuildInputs = [
