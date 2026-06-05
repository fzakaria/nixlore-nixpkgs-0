From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: 2.0.5 -> 2.1.0
Date: Fri, 05 Jun 2026 23:12:48 +0000
Message-ID: <528619.rc3365860486@nixpkgs.nixlore.dev>
In-Reply-To: <528619.patch.052f82e8116b@nixpkgs.nixlore.dev>
References: <528619@nixpkgs.nixlore.dev> <528619.patch.052f82e8116b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528619#discussion_r3365860486
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -59,7 +59,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^([0-9.]+)$"
> +    ];
> +  };

The version regex `^([0-9.]+)$` is overly permissive (it matches invalid versions like `2..1`, `1.`, or `...`). Consider tightening it to only accept dot-separated numeric components (e.g., requiring digits between dots), so the update script doesn't pick up malformed tags/releases.
