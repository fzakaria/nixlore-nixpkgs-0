From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Sun, 15 Nov 2026 21:55:16 +0000
Message-ID: <588469.c6901989672@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-6901989672
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this warning when launching it:

```
Save image and Save as PDF both require imagemagick
JBIG2 PDF compression requires jbig2
```

It can be fixed by:
```diff
diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index ac26f8a5c81a..c814064ad216 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -11,6 +11,7 @@
   djvulibre,
   libtiff,
   qpdf,
+  jbig2enc,
 
   # tests
   writableTmpDirAsHomeHook,
@@ -28,6 +29,8 @@ let
     djvulibre
     libtiff
     qpdf
+    imagemagickBig
+    jbig2enc
   ];
 
 in
```
