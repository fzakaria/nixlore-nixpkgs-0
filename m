From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 10:58:46 +0000
Message-ID: <547171.rc3820900132@nixpkgs.nixlore.dev>
In-Reply-To: <547171.r4981907920@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.r4981907920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3820900132
X-GitHub-Login: Qubasa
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

in both example backends, secrets live in a global path under `/var/lib/secrets-ng-ng-age/host/${config.networking.hostName}` this will create secret collisions if I have two nixosConfigurations with the same hostname in let's say two different git repos.
this will also lead garbage collect to delete  each others machines secrets
