From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boring: 0.11.7 -> 0.13.0
Date: Mon, 18 May 2026 12:00:58 +0000
Message-ID: <516657.rc3258695727@nixpkgs.nixlore.dev>
In-Reply-To: <516657.rc3255099442@nixpkgs.nixlore.dev>
References: <516657@nixpkgs.nixlore.dev> <516657.rc3255099442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516657#discussion_r3258695727
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
> @@ -5,30 +5,34 @@
> [...]
> +  vendorHash = "sha256-4YU0l2YhlMQzcKSMhXt3oEeCk87Yu90esiPelRs5/OQ=";
>  
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X main.version=${finalAttrs.version}"
> +    "-X internal/buildinfo.Version=${finalAttrs.version}"
> +    "-X internal/buildinfo.Commit=${builtins.substring 0 5 finalAttrs.src.hash}"

https://github.com/alebeck/boring/blob/b1697e6122ad24c9fbc2a4c9dff1be712440a05f/internal/buildinfo/buildinfo.go#L6 explicitly stated it should be a 5-char commit string
