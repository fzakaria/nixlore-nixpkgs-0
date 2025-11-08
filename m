From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.agda.base: fix build
Date: Sat, 08 Nov 2025 14:27:58 +0000
Message-ID: <459767.patch.4947d15dffda@nixpkgs.nixlore.dev>
In-Reply-To: <459767@nixpkgs.nixlore.dev>
References: <459767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459767/commits/4947d15dffdab7a02bc9d05e4401c19a2d62fc45
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the binary adga-mode has been deprecated
one is supposed to use the main binary with --emacs-mode instead
---
 nixos/tests/agda/base.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/agda/base.nix b/nixos/tests/agda/base.nix
index f804abda6f62..9fafd2f46000 100644
--- a/nixos/tests/agda/base.nix
+++ b/nixos/tests/agda/base.nix
@@ -26,7 +26,6 @@ in
   testScript = ''
     # agda and agda-mode are in path
     machine.succeed("agda --version")
-    machine.succeed("agda-mode")
 
     # Minimal script that typechecks
     machine.succeed("touch TestEmpty.agda")
