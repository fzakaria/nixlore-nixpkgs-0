From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Wed, 21 Oct 2026 12:06:37 +0000
Message-ID: <574069.rc4336567201@nixpkgs.nixlore.dev>
In-Reply-To: <574069.rc4326778271@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.rc4326778271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4336567201
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +      };
> +      postgres = mkIf cfg.aux.pgsql.enable {
> +        url = "host=/run/postgresql user=fluxer sslmode=disable";
> +        ssl = "false";
> +      };
> +      s3 = {
> +        # TODO change when switching out seaweedfs module
> +        endpoint = mkIf cfg.aux.seaweedfs.enable "http://192.168.0.130:8333";

Yeah, the whole seaweedfs situation is a mess right now (I also didn't do any hardening on the seaweedfs systemd service or try and make it very configurable). I saw someone on Matrix mention working on a proper seaweedfs module, so I will likely defer this PR until that is merged.
