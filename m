From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Mon, 13 Apr 2026 17:55:26 +0000
Message-ID: <505159.c4238512676@nixpkgs.nixlore.dev>
In-Reply-To: <505159@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#issuecomment-4238512676
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a patch that overrides the default config to use text only labels, which avoids the icon problem, and makes sure the package doesn't appear broken to users who don't happen to use an icon pack with the right icons:
```patch
commit d428aa0b87866f4788433614013185e74739421e
Author: Uzlkav <177883133+Uzlkav@users.noreply.github.com>
Date:   Mon Apr 13 17:50:53 2026 -0000

    sysboard: override default config to not depend on any icons

diff --git a/pkgs/by-name/sy/sysboard/package.nix b/pkgs/by-name/sy/sysboard/package.nix
index c3f01338bb55..4f04c1a6432a 100644
--- a/pkgs/by-name/sy/sysboard/package.nix
+++ b/pkgs/by-name/sy/sysboard/package.nix
@@ -8,7 +8,56 @@
   gtkmm4,
   gtk4-layer-shell,
 }:
+let
+  configTextOnly = ''
+    #sysboard {
+        background: @theme_base_color;
+        border-top: 1px solid @borders;
+        transition: all 3s linear;
+    }
 
+    #sysboard label {
+        background: mix(mix(@theme_base_color, CurrentColor, 0.15), blue, 0.005);
+        border-top: 1px solid rgba(255, 255, 255, 0.05);
+        border-radius: 6px;
+        margin: 7px 3px 7px 3px;
+        box-shadow: 0px 2px 2px rgba(0, 0, 0, 0.1);
+        font-size: 18px;
+        transition: background-color 0.1s ease-out;
+    }
+
+    /* Custom  colors */
+    #sysboard .full .key-Esc label,
+    #sysboard .full .key-Tab label,
+    #sysboard .full .key-Caps label,
+    #sysboard .key-Shift label,
+    #sysboard .full .key-Ctrl label,
+    #sysboard .full .key-Alt label,
+    #sysboard .full .key-Meta label,
+    #sysboard .full .key-Space label,
+    #sysboard .full .key-← label,
+    #sysboard .full .key-↑ label,
+    #sysboard .full .key-↓ label,
+    #sysboard .full .key-→ label,
+    #sysboard .key-Enter label,
+    #sysboard .full .key-\\ label,
+    #sysboard .key-Backspace label,
+    #sysboard .key-123 label,
+    #sysboard .key-abc label {
+        background: mix(@theme_base_color, CurrentColor, 0.075);
+    }
+
+    #sysboard .key-Shift label,
+    #sysboard .key-Backspace label,
+    #sysboard .key-Space label,
+    #sysboard .key-Enter label {
+        font-size: 18px;
+        background-position: center;
+        background-size: 32px;
+        background-repeat: no-repeat;
+    }
+  '';
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sysboard";
   version = "9.9.9-unstable-2025-10-23";
@@ -58,8 +107,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   # sysboard tries to manually `dlopen`'s its library component
   # again, use nix's path
+  # also edits default config to use text only labels
   postFixup = ''
     wrapProgram $out/bin/sysboard --prefix LD_LIBRARY_PATH : $out/lib
+
+    echo "${configTextOnly}" > $out/share/sys64/board/style.css
   '';
 
   meta = {
```
Are there any guidelines on overriding the default config of packages? I looked around but couldn't find examples.
