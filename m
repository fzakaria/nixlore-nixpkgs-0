From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.40.0 -> 0.41.0
Date: Thu, 25 Sep 2025 16:04:56 +0000
Message-ID: <445889.rc2379654015@nixpkgs.nixlore.dev>
In-Reply-To: <445889.rc2379289980@nixpkgs.nixlore.dev>
References: <445889@nixpkgs.nixlore.dev> <445889.rc2379289980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445889#discussion_r2379654015
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -47,6 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --zsh <($out/bin/codex completion zsh)
>    '';
> 
> +  postFixup = ''
> +    wrapProgram $out/bin/codex --prefix PATH : ${lib.makeBinPath [ ripgrep ]}
> +  '';
> +

Runtime dependency is a bit of an overloaded term here. A runtime dependency from the `buildInputs` POV would be some shared library that gets loaded by the binary at runtime. Whereas here it's literally a program that codex shells out to, hence why we need to make a wrapper and have it available on its PATH.
