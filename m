From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgx: add passthru.updateScript
Date: Wed, 15 Apr 2026 17:27:30 +0000
Message-ID: <510363.patch.6c6d3b0a985e@nixpkgs.nixlore.dev>
In-Reply-To: <510363@nixpkgs.nixlore.dev>
References: <510363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510363/commits/6c6d3b0a985eadeddd63a29bdf9009bb789e0e04
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
index d5c0a4692d81..367e9118bc04 100644
--- a/pkgs/by-name/rg/rgx/package.nix
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   pcre2,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "pcre2-engine" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/brevity1swos/rgx";
     description = "Terminal regex tester with real-time matching and multi-engine support";
