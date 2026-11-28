From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: add meta.identifiers.cpeParts
Date: Sat, 28 Nov 2026 17:47:36 +0000
Message-ID: <594653.patch.cdbe1e2fb7d3@nixpkgs.nixlore.dev>
In-Reply-To: <594653@nixpkgs.nixlore.dev>
References: <594653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594653/commits/cdbe1e2fb7d3f911daa9c622d5b4262a09ce403c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was setting up vulnerability tracking software, noticed this is
mis-identified, as there is another product named "fish" with no
connection. Sets the vendor here so that it can be auto-ingested into
tracking systems
---
 pkgs/by-name/fi/fish/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 827f835ed525..b50da6f5ca99 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -402,6 +402,7 @@ stdenv.mkDerivation (finalAttrs: {
       lonerOrz
     ];
     mainProgram = "fish";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "fishshell" finalAttrs.version;
   };
 
   passthru = {
