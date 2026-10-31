From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests: fix ghostty test in terminal-emulators
Date: Sat, 31 Oct 2026 08:17:41 +0000
Message-ID: <581298.patch.752bae5b501c@nixpkgs.nixlore.dev>
In-Reply-To: <581298@nixpkgs.nixlore.dev>
References: <581298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581298/commits/752bae5b501c8834d1bdf5b54bbe466c44524e67
X-GitHub-Login: pnicto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/579717#issuecomment-6451520553

Co-authored-by: Philip Taron <philip.taron@gmail.com>
(cherry picked from commit b5dcd1400bc6214da100d70195abebc61ade3ac7)
---
 nixos/tests/terminal-emulators.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index e0913974b86d..7a9489c58fbd 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -39,6 +39,7 @@ let
     germinal.pkg = p: p.germinal;
 
     ghostty.pkg = p: p.ghostty;
+    ghostty.cmd = "ghostty -e $command";
 
     gnome-terminal.pkg = p: p.gnome-terminal;
 
