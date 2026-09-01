From: "Asai Neko" <sugar@sne.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sing-box-for-desktop: add nixos tests
Date: Tue, 01 Sep 2026 10:35:07 +0000
Message-ID: <558752.patch.1d00ffbf3653@nixpkgs.nixlore.dev>
In-Reply-To: <558752@nixpkgs.nixlore.dev>
References: <558752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558752/commits/1d00ffbf36536fba93455daf389cf2724d2e1aa7
X-GitHub-Login: asaineko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi with codex 5.6-sol
---
 pkgs/by-name/si/sing-box-for-desktop/package-linux.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/si/sing-box-for-desktop/package-linux.nix b/pkgs/by-name/si/sing-box-for-desktop/package-linux.nix
index 27c5e451133d..2a6cf09e448a 100644
--- a/pkgs/by-name/si/sing-box-for-desktop/package-linux.nix
+++ b/pkgs/by-name/si/sing-box-for-desktop/package-linux.nix
@@ -11,6 +11,7 @@
   makeWrapper,
   nodejs_26,
   nodejs-slim_26,
+  nixosTests,
   pnpm_11,
   pnpmConfigHook,
 }:
@@ -215,6 +216,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit daemon dashboardPnpmDeps;
+    tests = {
+      inherit (nixosTests) sing-box-for-desktop;
+    };
     sourceRevision = finalAttrs.src.rev;
     dashboardRevision = "564dd76b2382af2fb72aee9fcc95af75db693d1a";
   };
