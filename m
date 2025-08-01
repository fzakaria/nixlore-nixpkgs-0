From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slsk-batchdl: init at 2.4.7
Date: Fri, 01 Aug 2025 05:14:28 +0000
Message-ID: <429199.rc2246925804@nixpkgs.nixlore.dev>
In-Reply-To: <429199.patch.c632f2a28bc2@nixpkgs.nixlore.dev>
References: <429199@nixpkgs.nixlore.dev> <429199.patch.c632f2a28bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429199#discussion_r2246925804
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slsk-batchdl/package.nix b/pkgs/by-name/sl/slsk-batchdl/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    # .NET 6 is EOL, .NET 8 works fine modulo the trimming flag.
> +    # See: https://github.com/fiso64/slsk-batchdl/issues/112
> +    sed \
> +        --in-place \
> +        --expression "s|<TargetFramework>net6\.0</TargetFramework>|<TargetFramework>net8\.0</TargetFramework>|g" \
> +        slsk-batchdl/slsk-batchdl.csproj \
> +        slsk-batchdl.Tests/slsk-batchdl.Tests.csproj
> +  '';

you should prefer to use substituteAll here as it will fail if it doesn't match any instances
