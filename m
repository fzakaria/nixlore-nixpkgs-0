From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Fri, 08 May 2026 14:45:55 +0000
Message-ID: <517800.r4253062091@nixpkgs.nixlore.dev>
In-Reply-To: <517800@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#pullrequestreview-4253062091
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wow, they are really committed to having the most convoluted emoji handling for some reason.

It's not perfect but I think it looks acceptable with the following patch:

Patch
```diff
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 37fbfa90c902..f44739f5afab 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -39,26 +39,6 @@ let
   webrtc = callPackage ./webrtc.nix { };
   ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
 
-  # Noto Color Emoji PNG files for emoji replacement; see below.
-  noto-fonts-color-emoji-woff = noto-fonts-color-emoji.overrideAttrs (prevAttrs: {
-    pname = "noto-fonts-color-emoji-woff";
-
-    nativeBuildInputs = prevAttrs.nativeBuildInputs or [ ] ++ [ woff2 ];
-
-    postBuild = ''
-      woff2_compress NotoColorEmoji.ttf
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share/noto-fonts-color-emoji-woff
-      cp NotoColorEmoji.woff2 $out/share/noto-fonts-color-emoji-woff
-
-      runHook postInstall
-    '';
-  });
-
   version = "8.9.0";
 
   src = fetchFromGitHub {
@@ -138,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     # before `fetchPnpmDeps` to ensure that the build doesn’t cache the
     # unlicensed emoji files.
     replaceVars ./replace-apple-emoji-with-noto-emoji.patch {
-      noto-emoji-woff = "${noto-fonts-color-emoji-woff}/share/noto-fonts-color-emoji-woff/NotoColorEmoji.woff2 ";
+      inherit noto-fonts-color-emoji;
     }
   );
 
diff --git a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
index 52d1b830fa75..402bc4cb9b00 100644
--- a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
+++ b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
@@ -1,23 +1,135 @@
+diff --git a/app/AssetService.main.ts b/app/AssetService.main.ts
+index 33b20b8d5..c122f8c67 100644
+--- a/app/AssetService.main.ts
++++ b/app/AssetService.main.ts
+@@ -32,7 +32,6 @@ const LOCAL_ASSETS = new Set([
+ 
+ // pathname to optional resource name
+ const OPTIONAL_ASSETS = new Map([
+-  ['optional-fonts/emoji-large.woff2', 'emoji-font.woff2'],
+ ]);
+ 
+ export class AssetService {
+diff --git a/app/protocol_filter.node.ts b/app/protocol_filter.node.ts
+index 17c68f0a4..4ed359de6 100644
+--- a/app/protocol_filter.node.ts
++++ b/app/protocol_filter.node.ts
+@@ -68,6 +68,7 @@ export function _createFileHandler({
+   const allowedRoots = [
+     userDataPath,
+     installPath,
++    "@noto-fonts-color-emoji@",
+     getAvatarsPath(userDataPath),
+     getBadgesPath(userDataPath),
+     getDraftPath(userDataPath),
 diff --git a/stylesheets/_fontfaces.scss b/stylesheets/_fontfaces.scss
-index d9f558cd4..f83f0940b 100644
+index d9f558cd4..45a42ecd1 100644
 --- a/stylesheets/_fontfaces.scss
 +++ b/stylesheets/_fontfaces.scss
-@@ -89,16 +89,11 @@ $protocol: 'asset://';
+@@ -89,7 +89,8 @@ $protocol: 'asset://';
  
  @font-face {
    font-family: 'Signal Emoji Small';
 -  src: url('#{$protocol}/fonts/emoji.woff2');
++  src: url('file://@noto-fonts-color-emoji@/share/fonts/noto/NotoColorEmoji.ttf');
++  size-adjust: 85%;
+ }
+ 
+ $largeEmojiFont: 'asset:///optional-fonts/emoji-large.woff2';
+diff --git a/stylesheets/components/fun/FunEmoji.scss b/stylesheets/components/fun/FunEmoji.scss
+index f96218420..612538cd3 100644
+--- a/stylesheets/components/fun/FunEmoji.scss
++++ b/stylesheets/components/fun/FunEmoji.scss
+@@ -8,14 +8,12 @@
+ }
+ 
+ .FunStaticEmoji {
+-  contain: strict;
+   display: inline-flex;
+   align-items: center;
+   justify-content: center;
+   position: relative;
+   z-index: 0;
+   flex: none;
+-  content-visibility: auto;
+   vertical-align: top;
+   letter-spacing: inherit;
+ 
+@@ -24,15 +22,6 @@
+   color: hsl(from currentColor h s l / 100%);
+ }
+ 
+-.FunStaticEmoji__Text {
+-  padding-top: 1px;
+-
+-  // Emoji font images are slightly higher than optical center
+-  @media (resolution >= 2x) {
+-    padding-top: 0.5px;
+-  }
 -}
 -
--$largeEmojiFont: 'asset:///optional-fonts/emoji-large.woff2';
--@if $is-storybook {
--  $largeEmojiFont: 'https://updates.signal.org/static/android/emoji/font/desktop-32-64-v2.0.4.woff2';
-+  src: url('@noto-emoji-woff@');
+ .FunStaticEmoji--Blot {
+   display: inline-flex;
+   margin-bottom: round(-0.4em + 3px, 1px);
+@@ -133,7 +122,6 @@ $inline-emoji-container-name: inline-emoji;
+ 
+ .FunInlineEmoji {
+   z-index: 0;
+-  contain: strict;
+   container: $inline-emoji-container-name / inline-size;
+   display: inline-block;
+   flex: none;
+@@ -142,8 +130,7 @@ $inline-emoji-container-name: inline-emoji;
+   font-size: var(--fun-inline-emoji-size, round(1.4em, 1px));
+   line-height: var(--fun-inline-emoji-size, round(1em, 1px));
+   letter-spacing: inherit;
+-  content-visibility: auto;
+-  vertical-align: bottom;
++  vertical-align: text-bottom;
  }
  
- @font-face {
-   font-family: 'Signal Emoji Large';
--  src: url($largeEmojiFont);
-+  src: url('@noto-emoji-woff@');
-   font-display: swap;
+ .FunInlineEmoji__Image {
+@@ -170,26 +157,6 @@ $inline-emoji-container-name: inline-emoji;
+   @container #{$inline-emoji-container-name} (width > 64px) {
+     display: none;
+   }
+-
+-  // Emoji font images are slightly higher than optical center
+-  @container #{$inline-emoji-container-name} (width > 16px) {
+-    padding-top: 0.5px;
+-  }
+-
+-  @container #{$inline-emoji-container-name} (width > 45px) {
+-    padding-top: 1px;
+-  }
+-
+-  @media (resolution >= 2x) {
+-    // Emoji font has images are slightly higher than optical center
+-    @container #{$inline-emoji-container-name} (width > 8px) {
+-      padding-top: 0.5px;
+-    }
+-
+-    @container #{$inline-emoji-container-name} (width > 40px) {
+-      padding-top: 1px;
+-    }
+-  }
+ }
+ 
+ .FunInlineEmoji__Jumbo {
+diff --git a/ts/components/fun/FunEmoji.dom.tsx b/ts/components/fun/FunEmoji.dom.tsx
+index 853f8b7cd..f4589f735 100644
+--- a/ts/components/fun/FunEmoji.dom.tsx
++++ b/ts/components/fun/FunEmoji.dom.tsx
+@@ -31,12 +31,6 @@ function getEmojiJumboUrl(
+   emoji: EmojiVariantData,
+   size: number | undefined
+ ): string | null {
+-  if (size != null && size < MIN_JUMBOMOJI_SIZE) {
+-    return null;
+-  }
+-  if (KNOWN_JUMBOMOJI.has(emoji.value)) {
+-    return `emoji://jumbo?emoji=${encodeURIComponent(emoji.value)}`;
+-  }
+   return null;
  }
+ 
```
