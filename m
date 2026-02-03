From: "Manuel Mendez" <git@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zf: Add updateScript
Date: Tue, 03 Feb 2026 17:33:45 +0000
Message-ID: <486620.patch.8c6d94d05dce@nixpkgs.nixlore.dev>
In-Reply-To: <486620@nixpkgs.nixlore.dev>
References: <486620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486620/commits/8c6d94d05dce05866cd258ab7d20763561aab865
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zf/zf/package.nix b/pkgs/by-name/zf/zf/package.nix
index 1090bc7267c1..7ad5e986bdfb 100644
--- a/pkgs/by-name/zf/zf/package.nix
+++ b/pkgs/by-name/zf/zf/package.nix
@@ -6,6 +6,7 @@
   testers,
   zig_0_15,
   callPackage,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     package = finalAttrs.finalPackage;
     version = finalAttrs.upstreamVersion;
   };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/natecraddock/zf";
