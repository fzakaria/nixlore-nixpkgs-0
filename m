From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Fri, 09 Jan 2026 01:29:42 +0000
Message-ID: <477800.rc2674494936@nixpkgs.nixlore.dev>
In-Reply-To: <477800.patch.3408d1a4a96e@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.patch.3408d1a4a96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2674494936
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -67,91 +67,86 @@
> [...]
> +          # shellcheck disable=SC2329
> +          clean_up() {
> +            ${rm} -f "$empty"
> +          }
> +          trap clean_up EXIT
> +          echo "{}" > "$empty"
> +
> +          current_inhibitors="$(${realpath} /run/current-system)/switch-inhibitors"

This is changing from booted-system to current-system?
