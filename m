From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 16:36:58 +0000
Message-ID: <482280.rc2713396704@nixpkgs.nixlore.dev>
In-Reply-To: <482280.patch.f796265cca56@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev> <482280.patch.f796265cca56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280#discussion_r2713396704
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-c/setup-hook.sh b/pkgs/by-name/ca/cargo-c/setup-hook.sh
> @@ -0,0 +1,155 @@
> [...]
> +        flagsArray+=("--no-default-features")
> +    fi
> +
> +    if [ -n "${cargoBuildFeatures-}" ]; then
> +        flagsArray+=("--features=$(concatStringsSep "," cargoBuildFeatures)")
> +    fi
> +
> +    concatTo flagsArray cargoCFlags

You will also want this to consume `checkFlags`
