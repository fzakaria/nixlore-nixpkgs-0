From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trex: fix nixpkgs-vet
Date: Mon, 22 Jun 2026 17:02:19 +0000
Message-ID: <534313.patch.c71c6384b39b@nixpkgs.nixlore.dev>
In-Reply-To: <534313@nixpkgs.nixlore.dev>
References: <534313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534313/commits/c71c6384b39bc93cb9e951d84bc19dd40bd36df2
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trex/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/trex/package.nix b/pkgs/by-name/tr/trex/package.nix
index 97f49654e1d6..362d6371748a 100644
--- a/pkgs/by-name/tr/trex/package.nix
+++ b/pkgs/by-name/tr/trex/package.nix
@@ -9,6 +9,8 @@
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "trex";
   version = "2.0.0";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/amebalabs/TRex/releases/download/v${finalAttrs.version}/TRex-${finalAttrs.version}.zip";
