From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] joypixels: Change back to distribution-specific licenses
Date: Fri, 02 Oct 2026 12:39:42 +0000
Message-ID: <569431.patch.0e3848bb7a6e@nixpkgs.nixlore.dev>
In-Reply-To: <569431@nixpkgs.nixlore.dev>
References: <569431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569431/commits/0e3848bb7a6efd61a61bd5f34af37276b89d9198
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The font has been updated, the licenses include the version, the general
license we switched to because the distribution-specific ones is now
outdated so we're switching back.

Also change to the plain text versions that are available because
they're smaller, simpler and potentially machine-readable.
---
 pkgs/by-name/jo/joypixels/package.nix | 37 +++++++++++++++++----------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/jo/joypixels/package.nix b/pkgs/by-name/jo/joypixels/package.nix
index 00229fc6b659..caf74efdda80 100644
--- a/pkgs/by-name/jo/joypixels/package.nix
+++ b/pkgs/by-name/jo/joypixels/package.nix
@@ -23,20 +23,31 @@ let
       fontFile = "joypixels-android.ttf";
     };
 
-  joypixels-free-license = lib.licenses.mkLicense {
-    shortName = "JoyPixels-Free";
-    fullName = "JoyPixels Free License Agreement";
-    url = "https://cdn.joypixels.com/free-license.pdf";
-    free = false;
-  };
+  joypixels-free-license =
+    let
+      inherit (systemSpecific) systemTag;
+    in
+    lib.licenses.mkLicense {
+      shortName = "JoyPixels-Free";
+      fullName = "JoyPixels Free License Agreement";
+      url = "https://cdn.joypixels.com/distributions/${systemTag}/license/free-license.txt";
+      free = false;
+    };
 
-  joypixels-license-appendix = lib.licenses.mkLicense {
-    shortName = "JoyPixels-NixOS-Appendix";
-    fullName = "JoyPixels ${systemSpecific.capitalized} License Appendix";
-    url = "https://cdn.joypixels.com/distributions/${systemSpecific.systemTag}/appendix/joypixels-license-appendix.pdf";
-    free = false;
-    redistributable = true;
-  };
+  joypixels-license-appendix =
+    let
+      inherit (systemSpecific)
+        capitalized
+        systemTag
+        ;
+    in
+    lib.licenses.mkLicense {
+      shortName = "JoyPixels-NixOS-Appendix";
+      fullName = "JoyPixels ${capitalized} License Appendix";
+      url = "https://cdn.joypixels.com/distributions/${systemTag}/appendix/joypixels-license-appendix.txt";
+      free = false;
+      redistributable = true;
+    };
 
   throwLicense = throw ''
     Use of the JoyPixels font requires acceptance of the license.
