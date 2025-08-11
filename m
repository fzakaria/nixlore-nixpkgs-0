From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paretosecurity: Add support for declarative linking
Date: Mon, 11 Aug 2025 12:09:23 +0000
Message-ID: <432756.rc2266509262@nixpkgs.nixlore.dev>
In-Reply-To: <432756.rc2266493523@nixpkgs.nixlore.dev>
References: <432756@nixpkgs.nixlore.dev> <432756.rc2266493523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432756#discussion_r2266509262
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/paretosecurity.nix b/nixos/modules/services/security/paretosecurity.nix
> @@ -6,16 +6,38 @@
> [...]
> +        default = true;
> +        description = "Set to false to disable the tray icon and run as a CLI tool only.";
> +      };
> +    };
> +
> +    users.users = lib.mkOption {
> +      type = with lib.types; attrsOf (submodule userOptions);
>      };

Thanks for taking the time to review!

1. Some of the settings are per-device, but there are definitely per-user settings that need to be checked for compliance. It's probably fine to focus on single-user scenario for now, but long term I imagine we'll need support for multi-user.

2. My main reason for using `users.users.alice.paretosecurity.inviteId` is to have validation that the user actually exists. I.e. if someone has `users.users.alice` and then `paretosecurity.users.bob.inviteId`, I want nix to complain. Is there a way to use `users.users.alice.paretosecurity` without polluting the `users.users` module if paretosecurity is not enabled?
