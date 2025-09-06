From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Sat, 06 Sep 2025 22:30:47 +0000
Message-ID: <436806.c3263259966@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#issuecomment-3263259966
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**review** (blocking): Move fau subpackage into `package.nix`

Since fau.nix is uncomplicated, we can include it as a subpackage within animdustry's package.nix like so:

``` diff
diff --git a/pkgs/by-name/an/animdustry/fau.nix b/pkgs/by-name/an/animdustry/fau.nix
deleted file mode 100644
index 8066f261f399..000000000000
--- a/pkgs/by-name/an/animdustry/fau.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  fetchFromGitHub,
-  buildNimPackage,
-}:
-buildNimPackage {
-  pname = "fau";
-  version = "0-unstable-2022-05-14";
-
-  src = fetchFromGitHub {
-    owner = "Anuken";
-    repo = "fau";
-    rev = "73df4a699873d0f82fd612a2a2ac63c21d3f2233";
-    hash = "sha256-9zwmFinDJV4+R/aiVVOQ/Bv30jX7NHJyufzMNWHGA+k=";
-    fetchSubmodules = true;
-  };
-
-  requiredNimVersion = 1;
-  lockFile = ./lock.json;
-}
diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
index 0dd70cf552c3..e7371fbdbe17 100644
--- a/pkgs/by-name/an/animdustry/package.nix
+++ b/pkgs/by-name/an/animdustry/package.nix
@@ -32,6 +32,22 @@ buildNimPackage (finalAttrs: {
     hash = "sha256-RND5AhlD9uTMg9Koz5fq7WMgJt+Ajiyi6K60WFbF0bg=";
   };

+  fau = buildNimPackage {
+    pname = "fau";
+    version = "0-unstable-2022-05-14";
+
+    src = fetchFromGitHub {
+      owner = "Anuken";
+      repo = "fau";
+      rev = "73df4a699873d0f82fd612a2a2ac63c21d3f2233";
+      hash = "sha256-9zwmFinDJV4+R/aiVVOQ/Bv30jX7NHJyufzMNWHGA+k=";
+      fetchSubmodules = true;
+    };
+
+    requiredNimVersion = 1;
+    lockFile = ./lock.json;
+  };
+
   buildInputs = [
     stdenv.cc.cc.lib
     libX11
@@ -44,8 +60,7 @@ buildNimPackage (finalAttrs: {
   ];

   nativeBuildInputs = [
-    fau
-
+    finalAttrs.fau
     autoPatchelfHook
     copyDesktopItems
   ];

```

**review** (blocking): remove lock.nix

I don't understand why this file exists, we only need `lock.json`

**review** (blocking): use latest commit

I don't see a strong enough reason to init this package at 1.2 when there's a more up-to-date version from the latest master. Writing `1.2-unstable-XX-YY-ZZZ` is fine and we should be using newer versions of the Nim compiler.

**review** (blocking): meta attrset.

The meta attribute has errors in it:

`longDescription`  Should be re-written to be more informative and also be capitalized and end in a period.

`description` mentions the term "gacha" but this is not a gacha game. 

`license` attribute can contain multiple licenses in a list, not just unfree. Also, running the game, the credits lists that the music in the game is licensed under unspecified creative commons licenses, those need to be tracked down as well, it's simply not enough to list everything as unfree.

**nitpick** (style): Remove newline separation and ordering.

There is no hard rule about how derivations should be structured, but using whitespaces/newlines as logical separators isn't needed, derivation builders are so simple anyway that there's no need to structure them. A good rule of thumb of mine is to order arguments/attributes in the order of use.

A good example is this:

``` nix
  desktopItems =
    let
      name = "Animdustry";
      exec = "animdustry";
      icon = exec;
    in
    makeDesktopItem {
      inherit name icon exec;
      desktopName = name;
      categories = [ "Game" ];
    };
```

There's no need to use a `let` binding here since it isn't saving as much time as writing out each entry. Duplicated entries are fine in derivations since the goal should be to read continuously from top to bottom without having to backtrack to understand everything.
