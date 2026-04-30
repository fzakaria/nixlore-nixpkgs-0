From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/vscodium: Do not test onboarding screen
Date: Thu, 30 Apr 2026 13:37:21 +0000
Message-ID: <515068.patch.705db1eee824@nixpkgs.nixlore.dev>
In-Reply-To: <515068@nixpkgs.nixlore.dev>
References: <515068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515068/commits/705db1eee8246caa5163e8e17bc6513df8b105a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is rewritten and disabled in vscodium.
https://github.com/microsoft/vscode/commits/1.116.0/src/vs/workbench/contrib/welcomeOnboarding/browser/welcomeOnboarding.contribution.ts
https://github.com/VSCodium/vscodium/commit/f66ae9798a768b0c57e2b941fc964b7564b676eb

Just test whether "Search" shows in title bar.
---
 nixos/tests/vscodium.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index eee205e69607..747dd4f70b82 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -64,9 +64,9 @@ let
 
           codium_running.wait() # type: ignore[union-attr]
           with codium_running: # type: ignore[union-attr]
-              # Wait until vscodium is visible. "File" is in the menu bar.
-              machine.wait_for_text('(Get|Started|with|Customize|theme)')
-              machine.screenshot('start_screen')
+              # Wait until vscodium is visible.
+              machine.wait_for_text('Search')
+              machine.screenshot('screen')
 
               test_string = 'testfile'
 
