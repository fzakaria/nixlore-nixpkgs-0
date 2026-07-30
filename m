From: "Deep Mehta" <mehtag118@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Preserve reproducible package fetches after browser gating
Date: Thu, 30 Jul 2026 01:12:24 +0000
Message-ID: <547269.patch.7f38649424fe@nixpkgs.nixlore.dev>
In-Reply-To: <547269@nixpkgs.nixlore.dev>
References: <547269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547269/commits/7f38649424fef999a20b98076476cdc8acefefe8
X-GitHub-Login: deepmehta11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IraVoice now requires an email-issued signature for browser-facing DMG downloads. Move the pending Nix package to the dedicated machine-distribution path while retaining the exact version and fixed-output hash.

Constraint: fetchurl cannot complete an interactive email form
Rejected: Follow the browser redirect | it returns HTML instead of the hashed DMG
Confidence: high
Scope-risk: narrow
Directive: Keep automated package fetches on the machine-distribution route
Tested: git diff --check; production artifact returned HTTP 200 with the declared SHA-256
---
 pkgs/by-name/ir/iravoice/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/iravoice/package.nix b/pkgs/by-name/ir/iravoice/package.nix
index 265eb25122c4..09a65c6ad58e 100644
--- a/pkgs/by-name/ir/iravoice/package.nix
+++ b/pkgs/by-name/ir/iravoice/package.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchurl {
-    url = "https://iravoice.com/downloads/IraVoice-${finalAttrs.version}.dmg";
+    url = "https://iravoice.com/downloads/distribution/IraVoice-${finalAttrs.version}.dmg";
     hash = "sha256-ZOT+T6mix1NgUwbe8O9uts0bbRL1MMk77MGvPcKSNN0=";
   };
 
