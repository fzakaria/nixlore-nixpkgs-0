From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tor-browser: drop archaic noscript.firstRunRedirection pref
Date: Thu, 29 Oct 2026 13:15:48 +0000
Message-ID: <580503.patch.5dda74998841@nixpkgs.nixlore.dev>
In-Reply-To: <580503@nixpkgs.nixlore.dev>
References: <580503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580503/commits/5dda74998841ea2de19cbcf4e7f7b7e77d112bcb
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when noscript was rewritten for the webextensions api back with tor
browser 8.0/esr 160, the preferences for noscript became obsolete.
see https://gitlab.torproject.org/tpo/applications/tor-browser/-/work_items/26039.
---
 pkgs/by-name/to/tor-browser/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 9f6736a68f51..67532b5804cf 100644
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
