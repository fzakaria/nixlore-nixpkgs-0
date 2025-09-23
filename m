From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.docker-tools-nix-shell: Fix test
Date: Tue, 23 Sep 2025 20:06:14 +0000
Message-ID: <445632.patch.f57583db804c@nixpkgs.nixlore.dev>
In-Reply-To: <445632@nixpkgs.nixlore.dev>
References: <445632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445632/commits/f57583db804c9da0c28646e2cce9f57046d99af0
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test fails because the VM doesn't have enough disk space. Inceasing
it by almost one GB makes the test pass.
---
 nixos/tests/docker-tools-nix-shell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools-nix-shell.nix b/nixos/tests/docker-tools-nix-shell.nix
index c2ae2124e0a1..e64db38e82cc 100644
--- a/nixos/tests/docker-tools-nix-shell.nix
+++ b/nixos/tests/docker-tools-nix-shell.nix
@@ -17,7 +17,7 @@ in
       { ... }:
       {
         virtualisation = {
-          diskSize = 3072;
+          diskSize = 4000;
           docker.enable = true;
         };
       };
