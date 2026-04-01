From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 01 Apr 2026 12:20:15 +0000
Message-ID: <505221.rc3021734118@nixpkgs.nixlore.dev>
In-Reply-To: <505221.patch.3a3c64ff7b6a@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.patch.3a3c64ff7b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3021734118
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1103,6 +1088,9 @@ with haskellLib;
>    pipes-extra = dontCheck super.pipes-extra;
>    posix-pty = dontCheck super.posix-pty; # https://github.com/merijn/posix-pty/issues/12
>    postgresql-binary = dontCheck super.postgresql-binary; # needs a running postgresql server
> +  # https://github.com/nikita-volkov/postgresql-types/issues/67
> +  postgresql-types = dontCheck (doJailbreak super.postgresql-types); # ptr-peeker ^>=0.1 too tight; tests need postgresql
> +  postgresql-simple-postgresql-types = dontCheck super.postgresql-simple-postgresql-types; # tests need testcontainers (Docker + PostgreSQL)

Should go into configuration-nix.nix then.
