From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.lomiri-calendar-app: Fix test
Date: Sat, 13 Dec 2025 08:08:57 +0000
Message-ID: <470375.patch.b8d4f4881ca7@nixpkgs.nixlore.dev>
In-Reply-To: <470375@nixpkgs.nixlore.dev>
References: <470375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470375/commits/b8d4f4881ca73755796ee1af7a7699174b58b0a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're trying to click a button that's at the bottom of the window. When IceWM's bar was removed, the button moved further down.

Adjust mouse coordinates accordingly.

(cherry picked from commit 1d3465e1c9ab4aad3b7c6e14b976922efb746888)
---
 nixos/tests/lomiri-calendar-app.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-calendar-app.nix b/nixos/tests/lomiri-calendar-app.nix
index 41061a066638..2d8a7ae10026 100644
--- a/nixos/tests/lomiri-calendar-app.nix
+++ b/nixos/tests/lomiri-calendar-app.nix
@@ -55,7 +55,7 @@
         machine.sleep(2)
 
         # Still on main page
-        machine.succeed("xdotool mousemove 500 720 click 1")
+        machine.succeed("xdotool mousemove 500 740 click 1")
         machine.sleep(2)
         machine.wait_for_text(r"(Date|Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday|All day|Name|Details|More)")
         machine.screenshot("lomiri-calendar_newevent")
