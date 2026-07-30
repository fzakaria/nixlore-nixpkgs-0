From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 30 Jul 2026 21:09:07 +0000
Message-ID: <544993.rc3686259955@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3652627958@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3652627958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3686259955
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out ${pname-compat}
> +    # coqide-server still mainly uses the Coq name
> +    ln -s $out/bin/coqidetop $out/bin/rocqidetop
> +    ln -s $out/lib/${pname-compat} $out/lib/${pname}
> +    ln -s $out/lib/${pname-compat} $OCAMLFIND_DESTDIR/${pname-compat}

That's a shame -- maybe there's a Rocq team member that could make a fix to the build script some other time.
