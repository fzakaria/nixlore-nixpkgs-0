From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Sun, 04 Oct 2026 15:15:49 +0000
Message-ID: <544112.rc4178214039@nixpkgs.nixlore.dev>
In-Reply-To: <544112.rc4159876784@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.rc4159876784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4178214039
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,281 @@
> [...]
> +    enable = mkEnableOption "Scholarsome, a web-based interactive flashcard learning software";
> +
> +    package = mkPackageOption pkgs "scholarsome" { };
> +
> +    host = mkOption {
> +      type = types.str;
> +      default = "localhost";
> +      description = "Domain Scholarsome will be running on. Do not include `http(s)://`.";

After a bit of testing, it seems like this env var doesn't do much.
But as per the documentation, it's supposed to be the public domain name ; I updated the description 👍

Since it doesn't do much, I think it's fine to keep `localhost` as default (it seems quite a few modules are doing that). This way only `scholarsome.enable = true` and `JWT_SECRET` in `scholarsome.settings`/`scholarsome.environmentFile` are required to bring an instance up.
