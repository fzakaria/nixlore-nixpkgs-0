From: "donnismoore" <donnismoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fantasque-sans-mono: use installFonts hook
Date: Tue, 17 Mar 2026 01:22:03 +0000
Message-ID: <500553.rc2943849672@nixpkgs.nixlore.dev>
In-Reply-To: <500553.rc2943588901@nixpkgs.nixlore.dev>
References: <500553@nixpkgs.nixlore.dev> <500553.rc2943588901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500553#discussion_r2943849672
X-GitHub-Login: donnismoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fantasque-sans-mono/package.nix b/pkgs/by-name/fa/fantasque-sans-mono/package.nix
> @@ -2,23 +2,31 @@
> [...]
> +  nativeBuildInputs = [ installFonts ];
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    install -Dm644 OTF/*.otf -t $out/share/fonts/opentype
> -    install -Dm644 README.md -t $out/share/doc/${pname}-${version}
> +    install -m644 -Dt $doc/${finalAttrs.pname}-${finalAttrs.version} {*.md,*.txt}

You are correct, I miss understood https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-using-split-packages and more specifically https://nixos.org/manual/nixpkgs/stable/#outputdoc. Due to that I thought that "$doc" would be symlinked to the path "/run/current-system/sw/share/run" thanks for the clarification I reviewed [builder.pl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/builder.pl) and this makes much more sense. TLDR commit amended
