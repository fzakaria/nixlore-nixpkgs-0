From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 30 Jul 2026 21:05:43 +0000
Message-ID: <544993.rc3686241964@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3686241964
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  # Override the whole installPhase since useDune=true still uses broken `coq`
> +  # related commands that fail currently
> +  # [/pkgs/build-support/rocq/default.nix#L225]
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out ${pname}

This derivation is installing `rocqidetop` too -- maybe see if you can get it to use the rocqide-server derivation's rocqidetop.
