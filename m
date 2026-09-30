From: "elBoberido" <elBoberido@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceoryx2-cli: init at 0.10.0
Date: Wed, 30 Sep 2026 10:25:25 +0000
Message-ID: <568388.rc4143556868@nixpkgs.nixlore.dev>
In-Reply-To: <568388.patch.805cf81e8214@nixpkgs.nixlore.dev>
References: <568388@nixpkgs.nixlore.dev> <568388.patch.805cf81e8214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568388#discussion_r4143556868
X-GitHub-Login: elBoberido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/iceoryx2-cli/package.nix b/pkgs/by-name/ic/iceoryx2-cli/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  cargoHash = "sha256-2CoBxHqefPIalvS9hpny11JbaqMBkOAYMMM/kxhcIlo=";
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  # Tests mutate PATH and fail when run in parallel
> +  dontUseCargoParallelTests = true;
> +
> +  # `iox2 <command>` only looks for `iox2-<command>` in PATH. Keep the commands of this package in

Hmm, it might make sense to also look in the same folder as the iox2 binary itself. @orecham do you remember if this once was part of the lookup and if we deliberately removed it?
