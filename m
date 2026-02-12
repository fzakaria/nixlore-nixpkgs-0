From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro: fix rebase errors
Date: Thu, 12 Feb 2026 14:46:40 +0000
Message-ID: <489805.c3891381805@nixpkgs.nixlore.dev>
In-Reply-To: <489805@nixpkgs.nixlore.dev>
References: <489805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489805#issuecomment-3891381805
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub's UI was making it frustratingly impossible to compare this against the former PR HEAD, so I did it manually:

```diff
❯ git diff HEAD 10910c4c03365ae3b813615f415dcb8c737fbecb
diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index 875e9ff66e5e9..0b7e85ad56e7e 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     makeWrapper
   ];
+
   buildInputs = [
     love
   ]
@@ -79,7 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
     lovely-injector
     curl
   ];
+
   dontUnpack = true;
+
   desktopItems = [
     (makeDesktopItem {
       name = "balatro";
@@ -90,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       icon = "balatro";
     })
   ];
+
   buildPhase = ''
     runHook preBuild

@@ -139,6 +143,7 @@ stdenv.mkDerivation (finalAttrs: {

   installPhase = ''
     runHook preInstall
+
     install -Dm644 $srcIcon $out/share/icons/hicolor/scalable/apps/balatro.png

     # Packaging the love file into the executable ensures lovely finds the game's name
```

Looks fixed.  Thanks for the merge and the follow up!
