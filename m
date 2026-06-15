From: "nikhilmaddirala" <nikhil.maddirala@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openclaw: clarify pnpm metadata normalization
Date: Mon, 15 Jun 2026 21:50:35 +0000
Message-ID: <532096.patch.d1f723afc790@nixpkgs.nixlore.dev>
In-Reply-To: <532096@nixpkgs.nixlore.dev>
References: <532096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532096/commits/d1f723afc7902a5eb0d8a7301fdb46ed32f5e823
X-GitHub-Login: nikhilmaddirala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclaw/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 88d43fbbb3bb..dd674ce62d39 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -15,8 +15,7 @@
 }:
 let
   pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_22; };
-  # Lockfile predates pnpm 11's stricter overrides/patchedDependencies
-  # validation; strip patchedDependencies from both files for frozen install.
+  # Keep fetchPnpmDeps and frozen offline install aligned on patchedDependencies.
   stripPatchedDeps = ''
     sed -i '/^patchedDependencies:/,/^[^ ]/{/^patchedDependencies:/d;/^  /d;}' pnpm-lock.yaml pnpm-workspace.yaml
   '';
