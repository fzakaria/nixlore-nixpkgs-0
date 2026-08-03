From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 03 Aug 2026 22:29:27 +0000
Message-ID: <544993.rc3708112252@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3686241964@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3686241964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3708112252
X-GitHub-Login: HugoMartel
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

You mean only having a single `ln -s ${rocqide-server}/bin/coqidetop $out/bin/coqidetop` in installPhase?
