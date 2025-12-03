From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Wed, 03 Dec 2025 22:52:49 +0000
Message-ID: <467550.rc2586865236@nixpkgs.nixlore.dev>
In-Reply-To: <467550.rc2586399245@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev> <467550.rc2586399245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#discussion_r2586865236
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3032,6 +3032,13 @@ with haskellLib;
> [...]
>    ] (doJailbreak super.http2-client);
>  
> +  # Needs tls >= 2.1.10
> +  http2-tls = super.http2-tls.override { tls = self.tls_2_1_12; };
> +
> +  # Relax http2 version bound (5.3.9 -> 5.3.10)
> +  # Tests fail with duplicate IsLabel instance error
> +  grapesy = dontCheck (doJailbreak super.grapesy);

Fixing tests would probably require fixing the test code, which I don't have the capacity for.

For the http2 version bump we can open upstream issue and hope for the best it doesn't break anything.
