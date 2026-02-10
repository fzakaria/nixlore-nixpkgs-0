From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Tue, 10 Feb 2026 17:32:04 +0000
Message-ID: <480680.rc2789318387@nixpkgs.nixlore.dev>
In-Reply-To: <480680.patch.f71c6ec3c926@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev> <480680.patch.f71c6ec3c926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#discussion_r2789318387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -2,54 +2,134 @@
> [...]
> +
> +    # Unset these, since tauriBuildHook would recursively call them
> +    unset preBuild postBuild
> +    tauriBuildHook
> +  '';
> +
> +  # we use the installPhase from cargo-tauri-hook when we're building the desktop variant
> +  installPhase = lib.optionalString (!isDesktopVariant) ''

I think if the condition to optionalString is false, we end up with an empty string and do not call the runHooks at all.
