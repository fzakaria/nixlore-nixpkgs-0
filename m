From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: reduce update time
Date: Mon, 11 May 2026 18:55:19 +0000
Message-ID: <518144.rc3221389951@nixpkgs.nixlore.dev>
In-Reply-To: <518144.rc3220533009@nixpkgs.nixlore.dev>
References: <518144@nixpkgs.nixlore.dev> <518144.rc3220533009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518144#discussion_r3221389951
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/update.sh b/pkgs/development/compilers/dotnet/source/update.sh
> @@ -39,152 +39,157 @@ EOF
> [...]
> -            fi
> -
> -            $(nix-build -A dotnetCorePackages.dotnet_$major.vmr.fetch-deps --no-out-link) >&2
> -        fi
> -    )
> -}
> +  (
> +    curl -fsSL https://api.github.com/repos/dotnet/dotnet/releases | \

This is also a good point, but where it's not introduced by this change I'd prefer to deal with it separately.
