From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domoticz: mark insecure
Date: Sun, 29 Mar 2026 04:10:25 +0000
Message-ID: <504591.patch.c6f296224ac7@nixpkgs.nixlore.dev>
In-Reply-To: <504591@nixpkgs.nixlore.dev>
References: <504591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504591/commits/c6f296224ac7ce1d699a45556f45337985fd96c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b96b5bfde8fe90d18fcbc4e52311c0279e809d3)
---
 pkgs/by-name/do/domoticz/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
index e9e10aae3263..beeeafccb3a0 100644
--- a/pkgs/by-name/do/domoticz/package.nix
+++ b/pkgs/by-name/do/domoticz/package.nix
@@ -105,5 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/domoticz.x86_64-darwin
     mainProgram = "domoticz";
+    knownVulnerabilities = [
+      "CVE-2026-1001"
+    ];
   };
 })
