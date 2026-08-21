From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:18:00 +0000
Message-ID: <547171.rc3830485173@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3820900132@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3820900132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830485173
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/example/common/backend-age.nix b/nixos/modules/security/secrets/example/common/backend-age.nix
> @@ -0,0 +1,202 @@
> [...]
> +      type = lib.types.functionTo lib.types.pathInStore;
> +      default = pkgs: pkgs.age;
> +      description = "The package to use for the 'age' CLI";
> +    };
> +
> +    hostDirectory = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/var/lib/secrets-ng-ng-age/host/${config.networking.hostName}";

Yes, a production backend would probably have the user specify a proper path in each config or something. I feel like the behaviour above is fine for the example backends, which are only meant to showcase the API, not be ready for production use (I've since added some comments making the unsafeness explicit). Do you have any suggestion for a better example behaviour?
