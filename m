From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] nixosTests.terminal-emulators.kgx: rename to nixosTests.terminal-emulators.gnome-console
Date: Thu, 03 Sep 2026 11:48:38 +0000
Message-ID: <559510.patch.600e02ca522f@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/600e02ca522fa86ec06a0e41149d6a3a57fcce4b
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/terminal-emulators.nix        | 9 +++++----
 pkgs/by-name/gn/gnome-console/package.nix | 2 +-
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index e0913974b86d..340d637e9d9c 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -40,6 +40,11 @@ let
 
     ghostty.pkg = p: p.ghostty;
 
+    gnome-console.pkg = p: p.gnome-console;
+    gnome-console.executable = "kgx";
+    gnome-console.cmd = "kgx -e $command";
+    gnome-console.kill = true;
+
     gnome-terminal.pkg = p: p.gnome-terminal;
 
     guake.pkg = p: p.guake;
@@ -50,10 +55,6 @@ let
 
     kermit.pkg = p: p.kermit-terminal;
 
-    kgx.pkg = p: p.kgx;
-    kgx.cmd = "kgx -e $command";
-    kgx.kill = true;
-
     kitty.pkg = p: p.kitty;
     kitty.cmd = "kitty $command";
 
diff --git a/pkgs/by-name/gn/gnome-console/package.nix b/pkgs/by-name/gn/gnome-console/package.nix
index 695bac3a631c..480c694b9cf4 100644
--- a/pkgs/by-name/gn/gnome-console/package.nix
+++ b/pkgs/by-name/gn/gnome-console/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  passthru.tests.test = nixosTests.terminal-emulators.kgx;
+  passthru.tests.test = nixosTests.terminal-emulators.gnome-console;
 
   meta = {
     description = "Simple user-friendly terminal emulator for the GNOME desktop";
