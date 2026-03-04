From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Wed, 04 Mar 2026 01:29:29 +0000
Message-ID: <490383.rc2881328115@nixpkgs.nixlore.dev>
In-Reply-To: <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev> <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#discussion_r2881328115
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,49 +1,150 @@
> [...]
> +      --replace-fail '"packageManager": "pnpm@10.2.1+sha512.398035c7bd696d0ba0b10a688ed558285329d27ea994804a52bad9167d8e3a72bcb993f9699585d3ca25779ac64949ef422757a6c31102c12ab932e5cbe5cc92"' '"_packageManager": "pnpm@10.2.1"'
> +  '';
> +
> +  # Upstream build flow reference:
> +  # https://github.com/msojocs/bilibili-linux/tree/master/tools
> +  # We mirror the logic from setup-bilibili + update-bilibili + fix-other.sh + extension.sh
> +  # here instead of invoking them directly.
> +  # Reason: those scripts call `wget` at build time

Can we patch those out?
