From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Sat, 03 Oct 2026 04:34:55 +0000
Message-ID: <566996.rc4171704780@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150135691@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150135691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4171704780
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> -    set -euo pipefail
> -    export PATH="${
> +  # CodeWeavers doesn't publish a version index; these stable redirect
> +  # endpoints (used by their own download buttons) 302 to the current
> +  # release's URL, so the version can be read straight off the
> +  # Location header instead of scraping any HTML.
> +  updateScript = writeShellScript "crossover-updater" ''
> +    set -eu -o pipefail

Sry, I somehow missed the `-o` flag that comes right after it🙈.
