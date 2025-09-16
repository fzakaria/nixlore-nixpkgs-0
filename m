From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/top-level/metrics.nix: tidy, speed up, and document what's happening in this file
Date: Tue, 16 Sep 2025 13:00:08 +0000
Message-ID: <442477.rc2352432851@nixpkgs.nixlore.dev>
In-Reply-To: <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev> <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477#discussion_r2352432851
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
> @@ -91,16 +91,27 @@ stdenvNoCC.mkDerivation {
> [...]
> +    mv hydra-metrics $out/nix-support/hydra-metrics
> 
> -    # Compress the raw output
> +    # Save and compress the raw output
> +    mv metrics $raw
>      xz -v $raw/*/output
> 
>      runHook postInstall

I like that separation, because it's easier to see now what the output will look like, with a shorter installPhase.
