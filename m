From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Tue, 24 Mar 2026 12:36:06 +0000
Message-ID: <503032.rc2981252405@nixpkgs.nixlore.dev>
In-Reply-To: <503032@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2981252405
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

(this is currently broken upstream, to fix in a separate pr)
