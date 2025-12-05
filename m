From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: fix cross-build
Date: Fri, 05 Dec 2025 03:07:27 +0000
Message-ID: <467142.rc2591256164@nixpkgs.nixlore.dev>
In-Reply-To: <467142.patch.4efbf5545968@nixpkgs.nixlore.dev>
References: <467142@nixpkgs.nixlore.dev> <467142.patch.4efbf5545968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467142#discussion_r2591256164
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
> @@ -62,42 +63,67 @@ buildGoModule (finalAttrs: {
> [...]
>    '';
>  
> -  preBuild = ''
> -    if [[ -d vendor ]]; then GOARCH= make -o assets assets-compress plugins; fi
> -  '';
> +  preBuild =
> +    let
> +      buildHostGenerated = buildPackages.buildGoModule {

could you extract `buildHostGenerated` into an attribute within `prometheus.passthru` or even just the toplevel `prometheus` derivation?

for example one can `nix-build -A prometheus.webUiStatic`; it would be nice for `nix-build -A prometheus.buildHostGenerated` to also be possible (handy when debugging/testing/reviewing).
