From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Wed, 11 Feb 2026 16:50:45 +0000
Message-ID: <480680.rc2794378153@nixpkgs.nixlore.dev>
In-Reply-To: <480680.rc2789318387@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev> <480680.rc2789318387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#discussion_r2794378153
X-GitHub-Login: TomaSajt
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

An empty string means unset in the nix-to-bash translation, so the installPhase specified in the bash scripts will run, which is, in this case, the cargo-tauri hook's installPhase.
The comment above this line tries to explain it, but I can change it if you give a better suggestion.
