From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 24 Sep 2026 08:28:32 +0000
Message-ID: <552103.rc4091495160@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4084230128@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4084230128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4091495160
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,414 @@
> [...]
> +      };
> +    };
> +
> +    # Make admin commands available in the shell
> +    environment.systemPackages = [ cfg.package ] ++ (lib.optional since0_16 pkgs.stalwart-cli);
> +
> +    networking.firewall =
> +      lib.mkIf (cfg.openFirewall && (builtins.hasAttr "listener" cfg.settings.server))

i'm struggling to find info on "new module syntax", can you provide a link?
