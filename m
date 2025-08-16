From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildUBoot: switch to using lib.extendMkDerivation
Date: Sat, 16 Aug 2025 05:13:25 +0000
Message-ID: <434135.rc2280247629@nixpkgs.nixlore.dev>
In-Reply-To: <434135.rc2280242125@nixpkgs.nixlore.dev>
References: <434135@nixpkgs.nixlore.dev> <434135.rc2280242125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434135#discussion_r2280247629
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/build-uboot.nix b/pkgs/misc/uboot/build-uboot.nix
> @@ -0,0 +1,156 @@
> [...]
> +          "buildUBoot now accepts `patches`, please switch from using `extraPatches` to `patches`"
> +          args.extraPatches or [ ]
> +        );
> +
> +      postPatch = ''
> +        ${lib.concatMapStrings (script: ''
> +          substituteInPlace ${script} \
> +          --replace "#!/usr/bin/env python3" "#!${pythonScriptsToInstall.${script}}/bin/python3"

Should be good now!
