From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Sat, 11 Apr 2026 14:17:41 +0000
Message-ID: <505852.rc3068139664@nixpkgs.nixlore.dev>
In-Reply-To: <505852.rc3035754762@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.rc3035754762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3068139664
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/wrapper.nix b/pkgs/by-name/bl/blender/wrapper.nix
> @@ -5,7 +5,7 @@
>    extraModules ? [ ],
>  }:
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = blender.pname + "-wrapped";

The correct change is to fix the output filename, not change the pname e.g.

```diff
-    makeWrapper ${blender}/bin/blender $out/bin/${finalAttrs.finalPackage.pname} \
+    makeWrapper ${blender}/bin/blender $out/bin/blender \
```

(it will also need to be changed in a few other places)
