From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixosTests.initrd-secrets: use EFI and unmark as broken on aarch64
Date: Sat, 07 Mar 2026 04:52:11 +0000
Message-ID: <497449.patch.367fa470af4e@nixpkgs.nixlore.dev>
In-Reply-To: <497449@nixpkgs.nixlore.dev>
References: <497449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497449/commits/367fa470af4e3e79c1db34ade09893df83173e63
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/initrd-secrets.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/tests/initrd-secrets.nix b/nixos/tests/initrd-secrets.nix
index e19ac4d6f3dc..e7a04aa8563c 100644
--- a/nixos/tests/initrd-secrets.nix
+++ b/nixos/tests/initrd-secrets.nix
@@ -12,15 +12,11 @@ let
     testing.makeTest {
       name = "initrd-secrets-${compressor}";
 
-      meta = {
-        maintainers = [ ];
-        broken = pkgs.stdenv.hostPlatform.isAarch64;
-      };
-
       nodes.machine =
         { ... }:
         {
           virtualisation.useBootLoader = true;
+          virtualisation.useEFIBoot = true;
           boot.initrd.secrets = {
             "/test" = secretInStore;
 
