From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Wed, 25 Mar 2026 16:27:42 +0000
Message-ID: <503032.rc2989497044@nixpkgs.nixlore.dev>
In-Reply-To: <503032.rc2981252405@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev> <503032.rc2981252405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2989497044
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -126,7 +126,7 @@
>                  (final: prev: {
>                    # Set tmpdir inside nixos-rebuild-ng to test
>                    # "Deploy works with very long TMPDIR"
> -                  nixos-rebuild-ng = prev.nixos-rebuild-ng.override { withTmpdir = "/tmp"; };
> +                  #nixos-rebuild-ng = prev.nixos-rebuild-ng.override { withTmpdir = "/tmp"; };

fixed in #503423, will rebase when that's merged
