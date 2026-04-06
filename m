From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] litestream: 0.3.14 -> 0.5.10
Date: Mon, 06 Apr 2026 19:06:50 +0000
Message-ID: <500605.rc3041174925@nixpkgs.nixlore.dev>
In-Reply-To: <500605.rc3040608643@nixpkgs.nixlore.dev>
References: <500605@nixpkgs.nixlore.dev> <500605.rc3040608643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500605#discussion_r3041174925
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/litestream.nix b/nixos/tests/litestream.nix
> @@ -11,38 +15,45 @@
> [...]
> -          done
> -
> -          find /var/lib/grafana -type d -exec chmod -v 775 {} \;
> -          find /var/lib/grafana -type f -exec chmod -v 660 {} \;
> -        '';
> +      # Litestream 0.5.x writes to the database (_litestream_seq table),
> +      # so grafana's data directory must be group-writable.
> +      systemd.tmpfiles.rules = [

Thank you. Fixed in 352d41c
