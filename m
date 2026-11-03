From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waypaper-engine: reduce closure size
Date: Tue, 03 Nov 2026 10:36:57 +0000
Message-ID: <582632.patch.5b1b0db449b3@nixpkgs.nixlore.dev>
In-Reply-To: <582632@nixpkgs.nixlore.dev>
References: <582632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582632/commits/5b1b0db449b371877618e86bfa8546b84482b08b
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper-engine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
index 6839f3818cb3..db69a389ea7b 100644
--- a/pkgs/by-name/wa/waypaper-engine/package.nix
+++ b/pkgs/by-name/wa/waypaper-engine/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "process.resourcesPath" "\"$out/bin\""
 
     pnpm exec vite build
+    CI=true pnpm prune --prod --ignore-scripts
 
     runHook postBuild
   '';
