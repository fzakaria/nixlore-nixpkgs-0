From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.73.0 -> 7.75.1
Date: Thu, 16 Oct 2025 16:08:39 +0000
Message-ID: <452197.rc2436603826@nixpkgs.nixlore.dev>
In-Reply-To: <452197.patch.936aa39307a6@nixpkgs.nixlore.dev>
References: <452197@nixpkgs.nixlore.dev> <452197.patch.936aa39307a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452197#discussion_r2436603826
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
> @@ -123,24 +123,24 @@ index 78c7563..83d196c 100644
> [...]
> ++    const emojiToNotoName = (emoji: string): string =>
> ++      `emoji_u${
> ++        [...emoji]
> ++          .filter(c => c != "\ufe0f")
> ++          .map(c => c.codePointAt(0)?.toString(16).padStart(4, "0"))
> ++          .join("_")
> ++      }.png`;
> ++    return `file://@noto-emoji-pngs@/${emojiToNotoName(emoji.value)}`;

There are two issues with the patch: the returned string must now contain the `url(...)` wrapper and the logic for returning `null`s must be removed. The first issue is caused by their refactoring – they wrapped it elsewhere in the code earlier. The second one is caused by the way we patch the css to always rely on the url being present, while the original code uses generated sheets with low resolution emojis as fallback when the url is not present.

Patch
```diff
diff --git a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
index feaee2eacff1..4f7f0bebcf26 100644
--- a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
+++ b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
@@ -125,22 +125,28 @@ index ea029fd5b..0e3563b4f 100644
  }
 
 diff --git a/ts/components/fun/FunEmoji.tsx b/ts/components/fun/FunEmoji.tsx
-index ddb30bf6d..0d7a2ebfc 100644
---- i/ts/components/fun/FunEmoji.tsx
-+++ w/ts/components/fun/FunEmoji.tsx
-@@ -24,7 +24,14 @@ function getEmojiJumboBackground(
-     return null;
-   }
-   if (KNOWN_JUMBOMOJI.has(emoji.value)) {
+index ddb30bf6d..5fc39339b 100644
+--- a/ts/components/fun/FunEmoji.tsx
++++ b/ts/components/fun/FunEmoji.tsx
+@@ -20,13 +20,14 @@ function getEmojiJumboBackground(
+   emoji: EmojiVariantData,
+   size: number | undefined
+ ): string | null {
+-  if (size != null && size < MIN_JUMBOMOJI_SIZE) {
+-    return null;
+-  }
+-  if (KNOWN_JUMBOMOJI.has(emoji.value)) {
 -    return `url(emoji://jumbo?emoji=${encodeURIComponent(emoji.value)})`;
-+    const emojiToNotoName = (emoji: string): string =>
-+      `emoji_u${
-+        [...emoji]
-+          .filter(c => c != "\ufe0f")
-+          .map(c => c.codePointAt(0)?.toString(16).padStart(4, "0"))
-+          .join("_")
-+      }.png`;
-+    return `file://@noto-emoji-pngs@/${emojiToNotoName(emoji.value)}`;
-   }
-   return null;
+-  }
+-  return null;
++  const emojiToNotoName = (emoji: string): string =>
++    `emoji_u${
++      [...emoji]
++        .filter(c => c != "\ufe0f")
++        .map(c => c.codePointAt(0)?.toString(16).padStart(4, "0"))
++        .join("_")
++    }.png`;
++  return `url(file://@noto-emoji-pngs@/${emojiToNotoName(emoji.value)})`;
  }
+ 
+ export type FunStaticEmojiSize =
```
