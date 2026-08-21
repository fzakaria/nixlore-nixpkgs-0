From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 21 Aug 2026 00:24:30 +0000
Message-ID: <544393.rc3826357867@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3820800655@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3820800655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3826357867
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,181 @@
> [...]
> +        in {option}`users.users`. Lingering is enabled automatically so the
> +        server can run without an active login session.
> +      '';
> +    };
> +
> +    settings = lib.mkOption {
> +      type = tomlFormat.type;
> +      default = { };

We could add conditional checks to ship eg settings.application with the canonical steam settings if programs.steam.enable = true etc, so it has some default settings; but probably out of scope for init pr. 

could be a later pr changing freeform json settings to an option type for some parts
