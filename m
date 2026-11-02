From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] tor-browser: drop archaic noscript.firstRunRedirection pref
Date: Mon, 02 Nov 2026 13:11:19 +0000
Message-ID: <582228.patch.1501cd30cb31@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/1501cd30cb318abd324201045fb495b2f919f498
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when noscript was rewritten for the webextensions api back with tor
browser 8.0/esr 160, the preferences for noscript became obsolete.
see https://gitlab.torproject.org/tpo/applications/tor-browser/-/work_items/26039.

(cherry picked from commit 5dda74998841ea2de19cbcf4e7f7b7e77d112bcb)
---
 pkgs/by-name/to/tor-browser/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 19791bb70157..bb73cf766f07 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -239,9 +239,6 @@ stdenv.mkDerivation rec {
     // Reset pref that captures store paths.
     clearPref("extensions.xpiState");
 
-    // Stop obnoxious first-run redirection.
-    lockPref("noscript.firstRunRedirection", false);
-
     // User should never change these.  Locking prevents these
     // values from being written to prefs.js, avoiding Store
     // path capture.
