From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Mon, 22 Dec 2025 15:04:59 +0000
Message-ID: <463029.rc2640163437@nixpkgs.nixlore.dev>
In-Reply-To: <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2640163437
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -38,13 +39,14 @@
> [...]
>      "--no-ask-password",
> -    "--pipe",
>      "--quiet",
>      "--service-type=exec",
>      "--unit=nixos-rebuild-switch-to-configuration",
>  ]
>  logger: Final = logging.getLogger(__name__)
> +unit: Final = "nixos-rebuild-switch-to-configuration"

I prefer to keep all constants UPPERCASE (the logger is the exception here because it is not exactly a constant, just a final value).

Also, the name should be more descriptive (e.g., `SYSTEM_UNIT`) and let's use it in the `--unit=nixos-rebuild-switch-to-configuration` line.
