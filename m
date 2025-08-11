From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paretosecurity: Add support for declarative linking
Date: Mon, 11 Aug 2025 12:01:38 +0000
Message-ID: <432756.rc2266493523@nixpkgs.nixlore.dev>
In-Reply-To: <432756.patch.93403bdacd38@nixpkgs.nixlore.dev>
References: <432756@nixpkgs.nixlore.dev> <432756.patch.93403bdacd38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432756#discussion_r2266493523
X-GitHub-Login: nikstur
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

I don't think it's a good idea to add this to `users.users` as this option would show up regardless of whether this module is enabled. If every module started adding their options to `users.users` this would be quite a mess.

I also don't think that what you want is a user abstraction in the Linux sense at all. As far as I understand it (from reading the website), you care (mostly) about device settings (esp. when I look at https://paretosecurity.com/linux/checks) and most of the abstractions seem to be on the device level, assuming there is one user per device.

I'd suggest to just have a single inviteId to link the entire device as opposed to assuming this is a multi-person workstation. If you really want to do this for multiple users on the same device, please implement this via a separate option like `paretosecurity.users.${name}.inviteId`.
