From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] beets{,Packages}: rewrite / reform
Date: Thu, 16 Oct 2025 22:34:57 +0000
Message-ID: <452540.rc2437617401@nixpkgs.nixlore.dev>
In-Reply-To: <452540.patch.a1e0137d061d@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev> <452540.patch.a1e0137d061d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540#discussion_r2437617401
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -0,0 +1,512 @@
> [...]
> +        name
> +        enable
> +        builtin
> +        propagatedBuildInputs
> +        testPaths
> +        wrapperBins
> +        ;
> +    };

Since this function is only used in one occasion down in `passthru`, I'd probably move it down there as well (or even inline it) because it makes the code easier to follow IMHO.

Alternatively maybe even move the plugin handling out of `passthru` into the `let` here so that we might avoid the recursive attribute set.
