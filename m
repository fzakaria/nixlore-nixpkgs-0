From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Sun, 26 Jul 2026 13:42:36 +0000
Message-ID: <544993.rc3652619546@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3652619546
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out ${pname}
> +    # Currently, the RocqIDE still uses the coqidetop
> +    ln -s ${rocqide-server}/bin/rocqidetop $out/bin/coqidetop

May be able to simplify this by using the default installPhase and adding this line to `postInstall`
