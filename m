From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Wed, 13 May 2026 21:06:29 +0000
Message-ID: <508733.rc3237449244@nixpkgs.nixlore.dev>
In-Reply-To: <508733.rc3237359217@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev> <508733.rc3237359217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#discussion_r3237449244
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcap/package.nix b/pkgs/by-name/hy/hyprcap/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -m755 hyprcap $out/bin/hyprcap
> +    wrapProgram $out/bin/hyprcap --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}

I'm just following [the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-overview)
> Add dependencies to buildInputs if they will end up copied or linked into the final output or otherwise used at runtime:
