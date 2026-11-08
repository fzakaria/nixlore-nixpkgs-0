From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cf: use pnpm fetcherVersion 5
Date: Sun, 08 Nov 2026 03:18:33 +0000
Message-ID: <584816.patch.e9720a6e556e@nixpkgs.nixlore.dev>
In-Reply-To: <584816@nixpkgs.nixlore.dev>
References: <584816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584816/commits/e9720a6e556eb40d10ad549ae8987b73d934256b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetcherVersion 5 keeps the virtual store out of the dependency archive,
which makes the --package-import-method=copy workaround for v11/links
unnecessary.
---
 pkgs/by-name/cf/cf/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index 7ebff2d64815..a79114d8f0f8 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -41,10 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     pnpm = pnpm_12;
-    fetcherVersion = 4;
-    # Avoid pnpm's macOS clone probe leaving v11/links in the dependency archive.
-    pnpmInstallFlags = [ "--package-import-method=copy" ];
-    hash = "sha256-cpi//8CVaU9KHJHetNKk0xW+YW6Lfo/d/KQZeGKX/Rs=";
+    fetcherVersion = 5;
+    hash = "sha256-9Wc9WV1aKSBjvyqVAH0kixBES+60KwudvrkwVpV/opo=";
   };
 
   nativeBuildInputs = [
