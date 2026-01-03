From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: init at 1.3.2
Date: Sat, 03 Jan 2026 10:28:08 +0000
Message-ID: <470407.rc2658850158@nixpkgs.nixlore.dev>
In-Reply-To: <470407.rc2658651021@nixpkgs.nixlore.dev>
References: <470407@nixpkgs.nixlore.dev> <470407.rc2658651021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470407#discussion_r2658850158
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +        url = "https://proton.me/download/pass-cli/${finalAttrs.version}/pass-cli-macos-x86_64";
> +        hash = "sha256-VmkTLyHNZ8p8wgvzHOYiQsbDTjzKsjyGDShcQZlAH7A=";
> +      };
> +      "x86_64-linux" = fetchurl {
> +        url = "https://proton.me/download/pass-cli/${finalAttrs.version}/pass-cli-linux-x86_64";
> +        hash = "sha256-X7FK1t0+SuBGgSsBuhYUCkcR8LtCQMjbplo5B1LSuh0=";
> +      };
> +    };

What do you mean here - move this to the `src` attribute instead of having it in `passthru.sources`, or just renaming `passthru.sources` to `passthru.src`? If you meant the first, then I don't think that's possible, since the update script requires the sources to be in `passthru`.
