From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: resolve modprobe through its store path
Date: Mon, 30 Nov 2026 20:36:38 +0000
Message-ID: <594853.rc4745151323@nixpkgs.nixlore.dev>
In-Reply-To: <594853.patch.b0638ce2287f@nixpkgs.nixlore.dev>
References: <594853@nixpkgs.nixlore.dev> <594853.patch.b0638ce2287f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594853#discussion_r4745151323
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdadm4/package.nix b/pkgs/by-name/md/mdadm4/package.nix
> @@ -59,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
>    doInstallCheck = true;
>  
>    postPatch = ''
> +    substituteInPlace util.c \
> +      --replace-fail '"modprobe md_mod"' '"${kmod}/bin/modprobe md_mod"'

```suggestion
      --replace-fail '"modprobe md_mod"' '"${lib.getExe' kmod "modprobe"} md_mod"'
```
