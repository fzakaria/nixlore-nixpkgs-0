From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rmlint:_2.10.2_=E2=86=92_2.11.0?=
Date: Thu, 05 Nov 2026 20:03:58 +0000
Message-ID: <583508.rc4485410712@nixpkgs.nixlore.dev>
In-Reply-To: <583508.rc4478690955@nixpkgs.nixlore.dev>
References: <583508@nixpkgs.nixlore.dev> <583508.rc4478690955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583508#discussion_r4485410712
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -76,19 +73,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # Otherwise tries to access /usr.
> -  prefixKey = "--prefix=";
> +  prefixKey = "PREFIX=";
>  
> -  sconsFlags = lib.optionals (!withGui) [ "--without-gui" ];
> +  sconsFlags =
> +    lib.optionals (!withGui) [ "--without-gui" ]
> +    ++ lib.optionals withGui [ "--allow-externally-managed" ];

I tested without the flag and the install failed:

```
    scons: *** Externally managed Python on /nix/store/…-python3-3.14.8/…
    Change PREFIX= or use --allow-externally-managed to override.
```

If you'd rather have this solved differently, happy to adjust.
