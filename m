From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tracking: migrate renderdoc from PCRE to PCRE2
Date: Sat, 30 May 2026 12:31:03 +0000
Message-ID: <525939.c4582820224@nixpkgs.nixlore.dev>
In-Reply-To: <525939@nixpkgs.nixlore.dev>
References: <525939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525939#issuecomment-4582820224
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm concurrently exploring 

```patch
@@ -101,7 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;

   postUnpack = ''
-    cp -r ${custom_swig} swig
+    cp -r ${swig.src} swig
     chmod -R +w swig
     patchShebangs swig/autogen.sh
   '';
```

and

```patch
@@ -80,7 +85,18 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     cmake
     makeWrapper
-    pcre
+    pcre2
+    # renderdoc still uses old pcre, but only at build time according to upstream author
+    # (ref https://github.com/baldurk/renderdoc/issues/3175#issuecomment-1857731610)
+    # This is sufficient to get the build going
+    (symlinkJoin {
+      name = "pcre-shim";
+      paths = [ buildPackages.pcre2.dev ];
+      postBuild = ''
+        ln -s $out/bin/pcre{2,}-config
+        ln -s $out/include/pcre{2,}.h
+      '';
+    })
     pkg-config
     python312Packages.python
     qt5.qtx11extras
```
