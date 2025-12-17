From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.devShellTools.nixos: Fix test
Date: Wed, 17 Dec 2025 23:36:55 +0000
Message-ID: <471839.patch.06989e75850f@nixpkgs.nixlore.dev>
In-Reply-To: <471839@nixpkgs.nixlore.dev>
References: <471839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471839/commits/06989e75850f924c905115e0ccfc09d7f36a943f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This increases the disk size, which I assume was consumed by the
various docker image operations.
---
 nixos/tests/docker-tools-nix-shell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools-nix-shell.nix b/nixos/tests/docker-tools-nix-shell.nix
index e64db38e82cc..96b2582938d0 100644
--- a/nixos/tests/docker-tools-nix-shell.nix
+++ b/nixos/tests/docker-tools-nix-shell.nix
@@ -17,7 +17,7 @@ in
       { ... }:
       {
         virtualisation = {
-          diskSize = 4000;
+          diskSize = 8000;
           docker.enable = true;
         };
       };
