From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Mon, 05 Jan 2026 10:20:51 +0000
Message-ID: <428674.rc2660996949@nixpkgs.nixlore.dev>
In-Reply-To: <428674.rc2425539895@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.rc2425539895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2660996949
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/opengist.nix b/nixos/modules/services/development/opengist.nix
> @@ -0,0 +1,184 @@
> [...]
> +            log-output = lib.mkOption {
> +              default = "stdout";
> +              description = "Logging output format.";
> +              type = lib.types.str;
> +              example = "file";
> +            };
> +            opengist-home = lib.mkOption {
> +              default = "/var/lib/opengist";

Recently learned about systemd's `BindPaths` and `UMask` which the user can use to mount the `/var/lib/opengist` directory to some custom directory, and that simplifies things here, don't need to use systemd.tmpfiles, statedirectory should suffice.
