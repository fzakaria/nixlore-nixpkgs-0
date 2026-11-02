From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] mullvad-browser: drop archaic noscript.firstRunRedirection pref
Date: Mon, 02 Nov 2026 13:11:20 +0000
Message-ID: <582228.patch.925651109340@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/9256511093405c6ead644c7ac584a89c3c20302b
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when noscript was rewritten for the webextensions api back with tor
browser 8.0/esr 160, the preferences for noscript became obsolete.
see https://gitlab.torproject.org/tpo/applications/tor-browser/-/work_items/26039.

(cherry picked from commit f979da9191ad4dd93c16b3cdd6dfe0b442790f71)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 9f7ca52db0d6..9a560c0de02c 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -220,9 +220,6 @@ stdenv.mkDerivation rec {
     // Reset pref that captures store paths.
     clearPref("extensions.xpiState");
 
-    // Stop obnoxious first-run redirection.
-    lockPref("noscript.firstRunRedirection", false);
-
     // Allow sandbox access to sound devices if using ALSA directly
     ${
       if (audioSupport && !pulseaudioSupport) then
