From: "goffrie" <goffrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oo7: 0.6.0 -> 0.7.1, and fix associated fallout
Date: Sat, 07 Nov 2026 09:30:30 +0000
Message-ID: <584231.rc4501123689@nixpkgs.nixlore.dev>
In-Reply-To: <584231.rc4501084355@nixpkgs.nixlore.dev>
References: <584231@nixpkgs.nixlore.dev> <584231.rc4501084355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584231#discussion_r4501123689
X-GitHub-Login: goffrie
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

Oh I didn't realize you can put an absolute path in libexecdir but that makes sense, thanks!
As written the suggestion gives the error `Got argument libexecdir as both -Dlibexecdir and --libexecdir. Pick one.` but using `--libexecdir=${oo7-server}/libexec` works
