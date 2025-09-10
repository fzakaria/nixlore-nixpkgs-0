From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Wed, 10 Sep 2025 13:33:15 +0000
Message-ID: <440513.rc2336785361@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.46541bf20247@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.46541bf20247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2336785361
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/otterwiki.nix b/nixos/modules/services/web-apps/otterwiki.nix
> @@ -0,0 +1,163 @@
> [...]
> +    default = { };
> +    description = "Configuration for instances of Otter Wiki.";
> +  };
> +
> +  config = {
> +    services.gunicorn.instances = mapToUnits (inst: {
> +      inherit (inst) process socket;
> +      app.package = pkgs.otterwiki;

A `package` option would be nice instead of the hard-coded `pkgs.otterwiki`, so updates or different versions can easily be tested/used.
