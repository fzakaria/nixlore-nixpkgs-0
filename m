From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 21:38:22 +0000
Message-ID: <540530.rc3669364010@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3669364010
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,123 @@
> [...]
> +    iconTheme = {
> +      package = mkPackageOption pkgs "icon theme" {
> +        nullable = true;
> +        default = null;
> +      };
> +
> +      name = mkOption {
> +        type = nullOr str;

if null this would produce `settings.cursor.theme = null` in the toml which would fail in type checking, should just be `str`.
