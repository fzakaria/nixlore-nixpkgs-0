From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Tue, 14 Oct 2025 09:40:19 +0000
Message-ID: <440513.rc2428539804@nixpkgs.nixlore.dev>
In-Reply-To: <440513.rc2418304495@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.rc2418304495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2428539804
X-GitHub-Login: pacien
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

Since DynamicUser is already ignored when static users/groups exist, and since null options are also ignored, I went ahead and removed this condition  altogether.
