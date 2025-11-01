From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-bin: strip signatures on darwin
Date: Sat, 01 Nov 2025 01:24:19 +0000
Message-ID: <457408.patch.cdb0403552b0@nixpkgs.nixlore.dev>
In-Reply-To: <457408@nixpkgs.nixlore.dev>
References: <457408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457408/commits/cdb0403552b07fc280ebd16f6ee41e6195925389
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper breaks signatures, and leaving them on binaries result in
firefox crashing on startup. While stripping them may break some plugins
that require them, at least the browser can start and be used as a
functional replacement for `firefox` derivation.
---
 .../networking/browsers/firefox/wrapper.nix          | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index c144a5076e75..b03c00bdd6e4 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -35,10 +35,20 @@
 
 ## configurability of the wrapper itself
 
-browser:
+browser_:
 
 let
   isDarwin = stdenv.hostPlatform.isDarwin;
+  browser =
+    # Wrapper breaks codesigning on macOS; though plugins that may require
+    # original mozilla signature (like 1Password) won't work with signatures
+    # stripped, at least the wrapped browser will launch.
+    if isDarwin then
+      browser_.overrideAttrs (oldAttrs: {
+        dontFixup = false;
+      })
+    else
+      browser_;
   wrapper =
     {
       applicationName ? browser.binaryName or (lib.getName browser), # Note: this is actually *binary* name and is different from browser.applicationName, which is *app* name!
