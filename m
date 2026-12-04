From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] planetblupi: init at 1.16.0-beta1
Date: Fri, 04 Dec 2026 09:34:29 +0000
Message-ID: <583741.c7407512352@nixpkgs.nixlore.dev>
In-Reply-To: <583741@nixpkgs.nixlore.dev>
References: <583741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583741#issuecomment-7407512352
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly! Thanks for going the extra mile. I was vague on purpose so it didn't sound like I expected that fix in the init PR. Testing without the proper hardware is very limited, even with the community builders, since they have no GUI.

I did some more testing and it worked for me on aarch64-darwin with the following changes:

Diff for darwin support (needs #597337)

```diff
diff --git a/pkgs/by-name/pl/planetblupi/package.nix b/pkgs/by-name/pl/planetblupi/package.nix
index fab5ca5f5679..7bff2517c230 100644
--- a/pkgs/by-name/pl/planetblupi/package.nix
+++ b/pkgs/by-name/pl/planetblupi/package.nix
@@ -6,6 +6,7 @@
   argagg,
   cmake,
   gettext,
+  libintl,
   pkg-config,
   ronn,
   SDL2,
@@ -34,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
           'cmake_minimum_required (VERSION 3.2)' \
           'cmake_minimum_required (VERSION 3.5)'
     ''
+    # Custom module adds Cocoa framework incorrectly on Darwin, use upstream one instead.
+    + ''
+      rm -v cmake/FindSDL2.cmake
+    ''
     # Adjust license location. $out makes the text go off the screen.
     + ''
       substituteInPlace src/event.cxx resources/po/*.po \
@@ -61,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     argagg
+    libintl
     SDL2
     SDL2_image
     SDL2_mixer
```

There is one bug I noticed on Linux too, but it is not a packaging one. The short movies do not play, see the [robot one here for example](https://youtu.be/Sv7f5Wub0Pw?t=34). That is a SDL_kitchensink bug. It was fixed in the 2.x version, but planetblupi does not work with it as is. That can be fixed upstream later.
