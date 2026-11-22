From: "prophetofxenu" <prophetofxenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fluentd: add environmentFile option
Date: Sun, 22 Nov 2026 23:35:45 +0000
Message-ID: <575059.rc4660578557@nixpkgs.nixlore.dev>
In-Reply-To: <575059.rc4650592085@nixpkgs.nixlore.dev>
References: <575059@nixpkgs.nixlore.dev> <575059.rc4650592085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575059#discussion_r4660578557
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/fluentd.nix b/nixos/modules/services/logging/fluentd.nix
> @@ -33,6 +33,16 @@ in
> [...]
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        description = ''
> +          The path to an environment file to pass to the service. Environment variables can be referenced
> +          in the fluentd config with `#{ENV['YOUR_ENV_VARIABLE']}` syntax.
> +        '';
> +        example = "/etc/fluentd/fluentd.env";

From reviewing [elsewhere](https://serverfault.com/questions/413397/how-to-set-environment-variable-in-systemd-service), I'm not sure there's a clear answer here. Is there an accept answer for NixOS specifically?

I would expect the user to set permissions accordingly, regardless of where it gets saved.
