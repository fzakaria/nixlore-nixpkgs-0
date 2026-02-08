From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: add minimal working example for settings
Date: Sun, 08 Feb 2026 11:09:42 +0000
Message-ID: <488274.rc2779145052@nixpkgs.nixlore.dev>
In-Reply-To: <488274.patch.95380db4b7f7@nixpkgs.nixlore.dev>
References: <488274@nixpkgs.nixlore.dev> <488274.patch.95380db4b7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488274#discussion_r2779145052
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -297,24 +297,25 @@ in
>                default_2fa_method = "totp";
>                log.level = "debug";
>                server.disable_healthcheck = true;
> +
> +              # Minimal session configuration example
> +              session = {
> +                name = "authelia_session";
> +                secret = "YOUR_SESSION_SECRET";

Instead defining this secret in an insecure way, it would be better to use `secrets.sessionSecretFile` like the others above
