From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vkbasalt: move let binding into file
Date: Wed, 27 May 2026 23:21:45 +0000
Message-ID: <525061.patch.65e3bf3236dd@nixpkgs.nixlore.dev>
In-Reply-To: <525061@nixpkgs.nixlore.dev>
References: <525061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525061/commits/65e3bf3236ddf89fafd11ad92728b022d84267ef
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vkbasalt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/vkbasalt/default.nix b/pkgs/tools/graphics/vkbasalt/default.nix
index 5b7257b24903..d64dfd679949 100644
--- a/pkgs/tools/graphics/vkbasalt/default.nix
+++ b/pkgs/tools/graphics/vkbasalt/default.nix
@@ -9,9 +9,12 @@
   libx11,
   spirv-headers,
   vulkan-headers,
-  vkbasalt32,
+  pkgsi686Linux,
 }:
 
+let
+  vkbasalt32 = pkgsi686Linux.vkbasalt;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vkbasalt";
   version = "0.3.2.10";
