From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 11:10:44 +0000
Message-ID: <477800.rc2671932185@nixpkgs.nixlore.dev>
In-Reply-To: <477800.rc2671057053@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.rc2671057053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2671932185
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -67,80 +67,85 @@
> [...]
> +          echo -n "Checking switch inhibitors..."
> +
> +          # Create a temporary file that we use in case a generation does not have
> +          # the switch-inhibitors file.
> +          empty="$(${mktemp} -t switch_inhibit.XXXX)"
> +          # shellcheck disable=SC2329
> +          clean_up() {
> +            ${rm} -rf "$empty"

Done.
