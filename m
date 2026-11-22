From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapFirefox: sign relocated darwin binaries
Date: Sun, 22 Nov 2026 00:59:15 +0000
Message-ID: <591542.patch.80f15d0f61b8@nixpkgs.nixlore.dev>
In-Reply-To: <591542@nixpkgs.nixlore.dev>
References: <591542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591542/commits/80f15d0f61b846e6355ac8e60fa9ffee094f53bd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox 159 introduced LC_DYLD_ENVIRONMENT in the macOS binary. Mozilla
patched llvm-strip to handle it in their toolchain [1]. They never sent
the patch to upstream though... Result: the signature is, silently, left
on the relocated binary, and macOS kills the process.

Explicitly adhoc-sign the binary after moving it to .firefox-old.

Note: this should now retain the original signatures on all items but
the main binary. For example, plugin-container.app is now
Mozilla-signed. This should be safe since the wrapper doesn't touch
these other files.

Fixes #583738
[1] https://github.com/mozilla-firefox/firefox/commit/1553fae0ec50
---
 .../networking/browsers/firefox/wrapper.nix   | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 3c4b268a3e51..3ba423c8677c 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -45,23 +45,10 @@
 
 ## configurability of the wrapper itself
 
-browser_:
+browser:
 
 let
   isDarwin = stdenv.hostPlatform.isDarwin;
-  browser =
-    # Wrapper breaks codesigning on macOS; though plugins that may require
-    # original mozilla signature (like 1Password) won't work with signatures
-    # stripped, at least the wrapped browser will launch.
-    if isDarwin then
-      browser_.overrideAttrs (
-        oldAttrs:
-        lib.optionalAttrs (oldAttrs.dontFixup or false) {
-          dontFixup = false;
-        }
-      )
-    else
-      browser_;
   wrapper =
     {
       applicationName ? browser.binaryName or (lib.getName browser), # Note: this is actually *binary* name and is different from browser.applicationName, which is *app* name!
@@ -508,6 +495,14 @@ let
             # Suffix the executable with -old, because -wrapped might already be used by the old wrapper.
             oldExe="$executablePrefix/.${applicationName}"-old
             mv "$executablePath" "$oldExe"
+        ''
+        # llvm-strip fails on Mozilla Mach-O binary:
+        # https://github.com/NixOS/nixpkgs/issues/583738
+        + lib.optionalString (isDarwin && browser.dontFixup or false) ''
+          source ${buildPackages.darwin.signingUtils}
+          signIfRequired "$oldExe"
+        ''
+        + ''
           fi
         ''
         + lib.optionalString (!isDarwin) ''
