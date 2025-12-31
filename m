From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: separate completion and integration cleanly, for real
Date: Wed, 31 Dec 2025 08:12:24 +0000
Message-ID: <474955.rc2654988998@nixpkgs.nixlore.dev>
In-Reply-To: <474955.rc2654980696@nixpkgs.nixlore.dev>
References: <474955@nixpkgs.nixlore.dev> <474955.rc2654980696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474955#discussion_r2654988998
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -43,16 +43,26 @@ let
> [...]
> +          }
> +        ' television/utils/shell/completion.$shell completion.$shell
> +
> +        installShellCompletion --cmd tv completion_pure.$shell
> +      done
> +
> +      # nushell doesn't contain regular completion for now
> +      "$out/bin/tv" init nu > $out/share/television/completion.nu

No, these files are for shell integration, not completion. I named them completion because they were previously used like that, and I don't want to change nixos module and home-manager again. The shell completions are not here.
