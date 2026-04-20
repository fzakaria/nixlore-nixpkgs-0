From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-types: unbreak
Date: Mon, 20 Apr 2026 12:36:25 +0000
Message-ID: <511704.rc3110653906@nixpkgs.nixlore.dev>
In-Reply-To: <511704.r4139980761@nixpkgs.nixlore.dev>
References: <511704@nixpkgs.nixlore.dev> <511704.r4139980761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511704#discussion_r3110653906
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1133,6 +1133,8 @@ with haskellLib;
>    pipes-extra = dontCheck super.pipes-extra;
>    posix-pty = dontCheck super.posix-pty; # https://github.com/merijn/posix-pty/issues/12
>    postgresql-binary = dontCheck super.postgresql-binary; # needs a running postgresql server
> +  # integration-tests suite needs docker/testcontainers; run only unit-tests.
> +  postgresql-types = overrideCabal { testTargets = [ "unit-tests" ]; } super.postgresql-types;

better to put this in configuration-nix.
