From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.40.0 -> 0.41.0
Date: Thu, 25 Sep 2025 14:12:20 +0000
Message-ID: <445889.rc2379289980@nixpkgs.nixlore.dev>
In-Reply-To: <445889.patch.a0b0df93018a@nixpkgs.nixlore.dev>
References: <445889@nixpkgs.nixlore.dev> <445889.patch.a0b0df93018a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445889#discussion_r2379289980
X-GitHub-Login: delafthi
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

Personal question here - what's considered the better approach?
1. to add runtime deps to `PATH` with `makeBinaryWrapper`
2. or to add them via `buildInputs`
