From: =?utf-8?q?Andr=C3=A9_Oliveira?= <p32blo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: add version to packages
Date: Wed, 30 Jul 2025 21:58:45 +0000
Message-ID: <429688.patch.416a1879f187@nixpkgs.nixlore.dev>
In-Reply-To: <429688@nixpkgs.nixlore.dev>
References: <429688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429688/commits/416a1879f187221e627085f2e48ca57e78c35672
X-GitHub-Login: p32blo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unixtools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 21c2ede1794e..f0ed6b55dd36 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -44,6 +44,7 @@ let
         };
         passthru = {
           inherit provider;
+          inherit (provider) version;
         }
         // lib.optionalAttrs (builtins.hasAttr "binlore" providers) {
           binlore.out = (binlore.synthesize (getBin bins.${cmd}) providers.binlore);
