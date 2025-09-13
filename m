From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc-wrapper,bintools-wrapper}: drop pie hardening flag
Date: Sat, 13 Sep 2025 00:47:54 +0000
Message-ID: <442510.rc2345694110@nixpkgs.nixlore.dev>
In-Reply-To: <442510@nixpkgs.nixlore.dev>
References: <442510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442510#discussion_r2345694110
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -283,11 +283,7 @@ lib.extendMkDerivation {
> [...]
>            + ''
>  
> -            # currently pie is only enabled by default in pkgsMusl
> -            # this will respect the `hardening{Disable,Enable}` flags if set
> -            if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
> -              export GOFLAGS="-buildmode=pie $GOFLAGS"
> -            fi
> +            export GOFLAGS="-buildmode=pie $GOFLAGS"

an alternative approach would be to only set this if CGO is enabled.

From a quick discussion in staging matrix seems like we can just turn it on. Arch guidelines turn it on for all go builds, for example.
