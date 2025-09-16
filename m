From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Tue, 16 Sep 2025 16:45:46 +0000
Message-ID: <436583.rc2353094207@nixpkgs.nixlore.dev>
In-Reply-To: <436583.rc2351732714@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev> <436583.rc2351732714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#discussion_r2353094207
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/radicle/adapters/native.nix b/nixos/modules/services/continuous-integration/radicle/adapters/native.nix
> @@ -0,0 +1,141 @@
> [...]
> +              name = lib.mkDefault name;
> +
> +              runtimePackages = with pkgs; [
> +                bash
> +                coreutils
> +                curl
> +                gawk
> +                gitMinimal

Hm, neither this module nor the radicle module (which also uses `gitMinimal`) depend on the git module, so I'm not sure it would make sense to use this option here. If you really want to use a different git package, you can just override the `runtimePackages` option in your config.
