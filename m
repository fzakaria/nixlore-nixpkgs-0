From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Tue, 14 Oct 2025 07:38:31 +0000
Message-ID: <428674.rc2428201823@nixpkgs.nixlore.dev>
In-Reply-To: <428674.rc2425539895@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.rc2425539895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2428201823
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

It allows specifing a custom directory to `opengist-home` and systemd-tmpfiles-setup.service will create that directory if it doesn't already exist.

We are anyway allowing customising `opengist-home` so might as well create it in the service ourselves.

also `systemd.tmpfiles.settings` is the newer way of specifying `systemd.tmpfiles.rules`.
