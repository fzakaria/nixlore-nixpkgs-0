From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarasa-gothic: use installFonts
Date: Mon, 02 Mar 2026 19:47:10 +0000
Message-ID: <495848.rc2874335557@nixpkgs.nixlore.dev>
In-Reply-To: <495848.rc2873995458@nixpkgs.nixlore.dev>
References: <495848@nixpkgs.nixlore.dev> <495848.rc2873995458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495848#discussion_r2874335557
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sarasa-gothic/package.nix b/pkgs/by-name/sa/sarasa-gothic/package.nix
> @@ -1,33 +1,23 @@
> [...]
> +  src = fetchzip {
>      # Use the 'ttc' files here for a smaller closure size.
>      # (Using 'ttf' files gives a closure size about 15x larger, as of November 2021.)
>      url = "https://github.com/be5invis/Sarasa-Gothic/releases/download/v${finalAttrs.version}/Sarasa-TTC-${finalAttrs.version}.zip";
> -    hash = "sha256-iM/AfX2Ws4/CVw7PWSNMTPz49WEK8m8RMFpsTUS7+CI=";
> +    hash = "sha256-eUkk3xCzNMRdOw6u7TaIJ6LOq1R7OSn174vIE24umG8=";
> +    stripRoot = false;
>    };

I mean, switching from fetchurl to fetchzip sounds irrelevant if all you want to do is to use `installFonts` for the package. (And I do prefer `fetchurl` as it's way easier to verify the hash without Nix)
