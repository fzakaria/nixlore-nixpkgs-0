From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fluentd: add environmentFile option
Date: Sat, 21 Nov 2026 04:43:35 +0000
Message-ID: <575059.rc4650592085@nixpkgs.nixlore.dev>
In-Reply-To: <575059.patch.b9a15e585791@nixpkgs.nixlore.dev>
References: <575059@nixpkgs.nixlore.dev> <575059.patch.b9a15e585791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575059#discussion_r4650592085
X-GitHub-Login: BenZuckier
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

is using a file from etc in the example encouraging non-best-practice? since it is world readable ?
