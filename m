From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: only link initrd when enabled
Date: Thu, 07 May 2026 07:50:56 +0000
Message-ID: <517546.rc3199774721@nixpkgs.nixlore.dev>
In-Reply-To: <517546.patch.a9803c7378bf@nixpkgs.nixlore.dev>
References: <517546@nixpkgs.nixlore.dev> <517546.patch.a9803c7378bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517546#discussion_r3199774721
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -412,7 +412,9 @@ in
>  
>            echo -n "$kernelParams" > $out/kernel-params
>  
> -          ln -s ${initrdPath} $out/initrd
> +          ${optionalString (config.boot.initrd.enable) ''

[nit] you don't need the parens

```suggestion
          ${optionalString config.boot.initrd.enable ''
```
