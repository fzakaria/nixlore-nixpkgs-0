From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunvm: fix aarch64-darwin support
Date: Sun, 13 Sep 2026 03:30:07 +0000
Message-ID: <562743.rc3998584990@nixpkgs.nixlore.dev>
In-Reply-To: <562743.r5189288365@nixpkgs.nixlore.dev>
References: <562743@nixpkgs.nixlore.dev> <562743.r5189288365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562743#discussion_r3998584990
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -136,6 +143,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s $out/lib/libkrun-efi.dylib $out/lib/libkrun.dylib
>    '';
>  
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    find $out/lib -type f -name '*.dylib' -exec codesign --force -s - {} \;
> +  '';
> +

```suggestion
```
