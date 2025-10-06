From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] guile: Clean up derivations, make a generic guile builder
Date: Mon, 06 Oct 2025 16:48:44 +0000
Message-ID: <447898.rc2407415894@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898#discussion_r2407415894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0/default.nix b/pkgs/development/interpreters/guile/2.0/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # Fixes stability issues with 00-repl-server.test
> +    (fetchpatch {
> +      url = "https://git.savannah.gnu.org/cgit/guile.git/patch/?id=2fbde7f02adb8c6585e9baf6e293ee49cd23d4c4";
> +      hash = "sha256-+xwK/3BYdqV7tmS1/eYgBdPxZjG19PMHwNHGwCsNzFw=";
> +    })
> +    ./filter-mkostemp-darwin.patch
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

same as above
