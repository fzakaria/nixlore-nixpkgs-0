From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Thu, 16 Apr 2026 12:21:05 +0000
Message-ID: <504538.rc3093117094@nixpkgs.nixlore.dev>
In-Reply-To: <504538.patch.25b82b35f811@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev> <504538.patch.25b82b35f811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#discussion_r3093117094
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/default.nix b/pkgs/development/compilers/dotnet/source/default.nix
> @@ -0,0 +1,220 @@
> [...]
> +      else
> +        {
> +          "sdk_${suffix.sdk}" = binary.${"sdk_${suffix.sdk}"};
> +        }
> +        //
> +          lib.optionalAttrs (lib.versionAtLeast source.sdk.version binary.${"sdk_${suffix.channel}"}.version)
> +            {
> +              "sdk_${suffix.channel}" = binary.${"sdk_${suffix.channel}"};

FWIW I'm not happy with all this arcane fiddling with attribute sets.

I wanted to abstract the logic of combining SDKs for the various releases, which have different levels of source-build support.

Doing it this way allowed me to leave the inputs (the generated files) mostly unchanged, and I could diff the outputs (the package set) to ensure no breaking changes.

Longer term I'd like to move this logic to generation-time, and generate one big nix expression for a release (binary releases, nuget packages, source metadata, workloads, etc).
