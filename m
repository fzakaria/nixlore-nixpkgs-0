From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd-grfcodec: unstable-2021-03-10 -> 6.2.0, embed & check version
Date: Sat, 31 Jan 2026 00:42:48 +0000
Message-ID: <483479.rc2748588307@nixpkgs.nixlore.dev>
In-Reply-To: <483479.rc2748500313@nixpkgs.nixlore.dev>
References: <483479@nixpkgs.nixlore.dev> <483479.rc2748500313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483479#discussion_r2748588307
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd-grfcodec/package.nix b/pkgs/by-name/op/openttd-grfcodec/package.nix
> @@ -5,25 +5,39 @@
> [...]
>      cmake
>      git
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/grfcodec";

I don't know what the binaries do to be honest, if I were to choose any of the four I'd pick `grfcodec` because it matches the name of the repo, but I'm not sure.
