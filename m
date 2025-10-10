From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Fri, 10 Oct 2025 01:27:24 +0000
Message-ID: <440513.rc2418304495@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2418304495
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/default.nix b/nixos/modules/services/web-servers/gunicorn/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +  instanceOptions = import ./instance-options.nix;
> +  cfg = config.services.gunicorn;
> +
> +  mapToUnits = f: lib.mapAttrs' (_: inst: lib.nameValuePair inst.process.unit (f inst));
> +
> +  serviceUserConfig =
> +    inst:
> +    if inst.process.user != null then

There doesn't seem to be any implication that `inst.process.group` needs to be set when `inst.process.user` is. Maybe both can be conditional?

Also, `DynamicUser` is not mutually exclusive with these options, you can ask systemd to name the dynamic user and the dynamic group. This is useful when poking around in the saved state of the application.
