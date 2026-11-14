From: "Frank Vasquez" <frank.vasquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: wait for the askpass fallback prompt on the console
Date: Sat, 14 Nov 2026 04:00:05 +0000
Message-ID: <587955.patch.7bc2fef03f2e@nixpkgs.nixlore.dev>
In-Reply-To: <587955@nixpkgs.nixlore.dev>
References: <587955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587955/commits/7bc2fef03f2e9fbaacbe377e2427af000de7469e
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With clevis-luks-askpass the passphrase prompt appears in parallel with
clevis, before the kernel has finished logging to tty0, so it scrolls
off the screen and the OCR wait in installer.clevisLuksAskpassFallback
times out. Wait for it on the serial console instead.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 6bc0ea255e52..a9985dc6e0ed 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1073,7 +1073,7 @@ let
           "udevadm settle")
       '';
       postBootCommands = optionalString fallback ''
-        target.wait_for_text("Please enter")
+        target.wait_for_console_text("Please enter passphrase")
         target.send_chars("password\n")
       '';
     };
