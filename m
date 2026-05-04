From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.multiscale-spatial-image: fix build
Date: Mon, 04 May 2026 18:59:07 +0000
Message-ID: <516443.rc3183802454@nixpkgs.nixlore.dev>
In-Reply-To: <516443.patch.86ba090bd48b@nixpkgs.nixlore.dev>
References: <516443@nixpkgs.nixlore.dev> <516443.patch.86ba090bd48b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516443#discussion_r3183802454
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7805,6 +7801,20 @@ self: super: with self; {
>      }
>    );
>  
> +  itkwasm = callPackage ../development/python-modules/itkwasm { };
> +
> +  itkwasm-downsample = callPackage ../development/python-modules/itkwasm-downsample { };

`treefmt` is needed here:

```
-  itkwasm-downsample-emscripten = callPackage ../development/python-modules/itkwasm-downsample-emscripten { };
+  itkwasm-downsample-emscripten =
+    callPackage ../development/python-modules/itkwasm-downsample-emscripten
+      { };
 
   itkwasm-downsample-wasi = callPackage ../development/python-modules/itkwasm-downsample-wasi { };
 
   itkwasm-image-io = callPackage ../development/python-modules/itkwasm-image-io { };
 
-  itkwasm-image-io-emscripten = callPackage ../development/python-modules/itkwasm-image-io-emscripten { };
+  itkwasm-image-io-emscripten =
+    callPackage ../development/python-modules/itkwasm-image-io-emscripten
+      { };
```
