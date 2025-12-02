From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.bin.core{,-big}: fix build with gcc15
Date: Tue, 02 Dec 2025 07:39:55 +0000
Message-ID: <467049.patch.da39f2d97765@nixpkgs.nixlore.dev>
In-Reply-To: <467049@nixpkgs.nixlore.dev>
References: <467049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467049/commits/da39f2d977657a515d40aa7380b732806c0c84a3
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add `"CFLAGS=-std=gnu17"` to `configureFlags`

Fixes build failure with gcc15:
```
euptex0.c:13216:11: error: two or more data types in declaration specifiers
13216 |   boolean bool  ;
      |           ^~~~
euptex0.c:13216:3: warning: useless type name in empty declaration
13216 |   boolean bool  ;
      |   ^~~~~~~
euptex0.c:13370:12: error: expected identifier or '(' before '=' token
13370 |       bool = scankeyword ( 876 ) ;
      |            ^
euptex0.c:13372:17: error: expected identifier or '(' before ')' token
13372 |       if ( bool )
      |                 ^
euptex0.c:13372:12: error: declaration in the controlling expression
must have an initializer
13372 |       if ( bool )
      |            ^~~~
euptex0.c:13385:23: error: expected expression before 'bool'
13385 |       getmd5sum ( s , bool ) ;
      |                       ^~~~
```
---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 0c9d10fab28f..d6cc70a64c0f 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -176,6 +176,7 @@ let
       "--disable-texlive" # do not build the texlive (TeX Live scripts) package
       "--disable-linked-scripts" # do not install the linked scripts
       "-C" # use configure cache to speed up
+      "CFLAGS=-std=gnu17" # fix build with gcc15
     ]
     ++ withSystemLibs [
       # see "from TL tree" vs. "Using installed"  in configure output
