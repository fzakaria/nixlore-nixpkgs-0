From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audibleplanets: init at 1.2.3a
Date: Mon, 15 Dec 2025 16:37:25 +0000
Message-ID: <471030.rc2620101022@nixpkgs.nixlore.dev>
In-Reply-To: <471030.r3579078385@nixpkgs.nixlore.dev>
References: <471030@nixpkgs.nixlore.dev> <471030.r3579078385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471030#discussion_r2620101022
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audibleplanets/package.nix b/pkgs/by-name/au/audibleplanets/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  # JUCE dlopens these at runtime, standalone executable does not open without them
> +  NIX_LDFLAGS = [
> +    "-lX11"
> +    "-lXext"
> +    "-lXcursor"
> +    "-lXinerama"
> +    "-lXrandr"
> +    "-lXrender"

This is here but I don't see it in the `buildInputs`, probably it works because it's transitively available. I would explicitly add it or I would see if it builds without.
