From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Mon, 13 Oct 2025 08:22:37 +0000
Message-ID: <428674.rc2425539895@nixpkgs.nixlore.dev>
In-Reply-To: <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2425539895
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

`systemd.tmpfiles.settings` could be used to allow overriding this directory. many services do that in the service definition itself, I undertand that it can be done outside but no harm in providing it in the service given that nixos is a systemd-only distro as of now.
