From: "hesprs" <190185753+hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] anytype: update `outputHash` of `node_modules` for Bun 1.4
Date: Mon, 24 Aug 2026 11:53:17 +0000
Message-ID: <556047.patch.16078bcc5343@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047/commits/16078bcc5343dd8d8cf537614e4a15e09b961bae
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bun 1.4 defaults to isolated linker (pnpm-style) `node_modules` installation, which changes the `node_modules` shape and causes hash mismatch. This change is harmless and doesn't impact building or runtime. Updated `node_modules` FOD hash to match Bun 1.4 installation.
---
 pkgs/by-name/an/anytype/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 1ce2d4af2561..24b8d3c45f05 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -87,7 +87,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     dontFixup = true;
 
-    outputHash = "sha256-phvOKUOqXwqNvZ6njyEf6CTBlDTP8CmSglmaUWqDXqI=";
+    outputHash = "sha256-MaqiNcD2unlMDPtt2vuNDa+kGXY61Hv93SuyW/+s4XM=";
     outputHashMode = "recursive";
   };
 
