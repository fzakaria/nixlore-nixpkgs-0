From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: fix build, move off of Python310
Date: Sat, 14 Feb 2026 16:46:13 +0000
Message-ID: <489427.rc2807673200@nixpkgs.nixlore.dev>
In-Reply-To: <489427.patch.1f45aafbae0e@nixpkgs.nixlore.dev>
References: <489427@nixpkgs.nixlore.dev> <489427.patch.1f45aafbae0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489427#discussion_r2807673200
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldmud/package.nix b/pkgs/by-name/ld/ldmud/package.nix
> @@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
>        export LDFLAGS="$LDFLAGS -L${libiconv}/lib -liconv"
>      '';
>  
> +  NIX_CFLAGS_COMPILE = [ "-std=gnu99" ];

```suggestion
  env.NIX_CFLAGS_COMPILE = [
    # <COMMENT FOR CONTEXT, ERROR, ...>
    "-std=gnu99"
  ];
```
