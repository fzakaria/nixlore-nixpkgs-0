From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Fri, 09 Jan 2026 09:39:59 +0000
Message-ID: <477800.rc2675498974@nixpkgs.nixlore.dev>
In-Reply-To: <477800.rc2674494936@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.rc2674494936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2675498974
X-GitHub-Login: r-vdp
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

Yeah, that's intentional. While adding the VM test I realised that it makes a lot more sense to always compare the new generation to the currently active one, and not to the one that was originally booted.

When checking whether a reboot is recommended, we should compare to the booted generation, but that's not what this script is doing.
