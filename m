From: "Max Wipfli" <mail@maxwipfli.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync: Make system tray icons work
Date: Sat, 10 Jan 2026 10:39:45 +0000
Message-ID: <478691.patch.65f88703084b@nixpkgs.nixlore.dev>
In-Reply-To: <478691@nixpkgs.nixlore.dev>
References: <478691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478691/commits/65f88703084b177fa0b7729bfbd68d7986f24bb8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3464af1959b2d8023a5d22f7cbc61348b775c203)
---
 pkgs/by-name/in/insync/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
index 1cdc8816d1ea..b9257b1a572b 100644
--- a/pkgs/by-name/in/insync/package.nix
+++ b/pkgs/by-name/in/insync/package.nix
@@ -74,6 +74,9 @@ buildFHSEnv {
     pkgs: with pkgs; [
       libudev0-shim
       insync-pkg
+      # Qt requires usr/share/icons/hicolor/index.theme file (provided by hicolor-icon-theme) to be
+      # present to successfully find the system tray icons.
+      hicolor-icon-theme
     ];
 
   extraInstallCommands = ''
@@ -117,10 +120,6 @@ buildFHSEnv {
       and built in sharing.
 
       There is a 15-day free trial, and it is a paid application after that.
-
-      Known bug(s):
-
-      1) Currently the system try icon does not render correctly.
     '';
     mainProgram = "insync";
   };
