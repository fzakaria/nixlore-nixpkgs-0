From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/stalwart: migrate to new configurations option
Date: Mon, 21 Jul 2025 17:30:08 +0000
Message-ID: <427207.patch.3b40a278d132@nixpkgs.nixlore.dev>
In-Reply-To: <427207@nixpkgs.nixlore.dev>
References: <427207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427207/commits/3b40a278d1327bda1dc13163dc2edf57bde42b07
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be accessed by:
    nix-repl> nixosTests.stalwart-mail.config.configurations.main

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/stalwart/stalwart-mail.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/stalwart/stalwart-mail.nix b/nixos/tests/stalwart/stalwart-mail.nix
index f7b733f7f658..3e0d5323dd14 100644
--- a/nixos/tests/stalwart/stalwart-mail.nix
+++ b/nixos/tests/stalwart/stalwart-mail.nix
@@ -10,13 +10,10 @@ in
 {
   name = "stalwart-mail";
 
+  configurations.main = ./stalwart-mail-config.nix;
   nodes.main =
     { pkgs, ... }:
     {
-      imports = [
-        ./stalwart-mail-config.nix
-      ];
-
       environment.systemPackages = [
         (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
           from smtplib import SMTP
