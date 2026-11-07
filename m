From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oo7: 0.6.0 -> 0.7.1, and fix associated fallout
Date: Sat, 07 Nov 2026 09:18:31 +0000
Message-ID: <584231.rc4501084355@nixpkgs.nixlore.dev>
In-Reply-To: <584231.patch.4434c5c1978d@nixpkgs.nixlore.dev>
References: <584231@nixpkgs.nixlore.dev> <584231.patch.4434c5c1978d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584231#discussion_r4501084355
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7-pam/package.nix b/pkgs/by-name/oo/oo7-pam/package.nix
> @@ -30,9 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      systemdLibs
>    ];
>  
> +  # oo7-pam hardcodes the path $out/libexec/oo7-daemon-login, which is part of oo7-server
> +  postInstall = ''
> +    mkdir -p "$out/libexec"
> +    ln -s "${oo7-server}/libexec/oo7-daemon-login" "$out/libexec/oo7-daemon-login"
> +  '';

This should be cleaner

```suggestion
  # oo7-pam requires oo7-daemon-login, which is part of oo7-server
  mesonFlags = [
    (lib.mesonOption "libexecdir" "${oo7-server}/libexec")
  ];
```

currently, it is only [used for the helper path](https://github.com/search?q=repo%3Alinux-credentials%2Foo7+%27libexecdir%27+path%3A%2F%5Epam%5C%2F%2F&type=code)

making helper_path an option upstream to override it directly would be better, but this can probably be done later
