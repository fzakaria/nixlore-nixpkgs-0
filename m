From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 03 Aug 2026 22:28:43 +0000
Message-ID: <544993.rc3708108742@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3686241964@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3686241964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3708108742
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

Actually that would cause issues when used in a Nix profile, hmm.
Could you write a `postPatch` that calls

```
substituteInPlace ide/rocqide/ideutils.ml \
  --replace-fail 'System.get_toplevel_path "coqidetop"' '${lib.getExe coqidetop}'
```
