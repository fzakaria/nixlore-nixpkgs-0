From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paretosecurity: Add support for declarative linking
Date: Mon, 11 Aug 2025 12:24:49 +0000
Message-ID: <432756.rc2266546246@nixpkgs.nixlore.dev>
In-Reply-To: <432756.rc2266493523@nixpkgs.nixlore.dev>
References: <432756@nixpkgs.nixlore.dev> <432756.rc2266493523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432756#discussion_r2266546246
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

> I want nix to complain.

You could write an assertion that checks this at build time of the system.

However, you should also consider that some people manage their users outside of Nix. I.e. via mutable users or LDAP, where they won't show up in Nix. Especially for larger organizations LDAP is quite common.

I think that runtime checking (i.e. in the service) would be the most flexibe and future proof, but I don't have strong opinions about this. Just some pointers.
