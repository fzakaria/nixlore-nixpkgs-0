From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: reduce update time
Date: Mon, 11 May 2026 16:32:49 +0000
Message-ID: <518144.rc3220533009@nixpkgs.nixlore.dev>
In-Reply-To: <518144.patch.a8b045259983@nixpkgs.nixlore.dev>
References: <518144@nixpkgs.nixlore.dev> <518144.patch.a8b045259983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518144#discussion_r3220533009
X-GitHub-Login: JamieMagee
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

On .NET 10+ the outer loop at the bottom calls `updateSdk` once per SDK feature band in the same channel, so this fetches the same releases JSON repeatedly (and burns unauthenticated GitHub rate-limit budget). Hoisting the `curl` above the loop and passing the JSON in as a parameter would avoid the duplicate work.
