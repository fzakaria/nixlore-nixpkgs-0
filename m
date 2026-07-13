From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] backrest.services.default: init
Date: Mon, 13 Jul 2026 13:23:31 +0000
Message-ID: <541020.rc3570973439@nixpkgs.nixlore.dev>
In-Reply-To: <541020.patch.a2a65e2cb197@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev> <541020.patch.a2a65e2cb197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020#discussion_r3570973439
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/service.nix b/pkgs/by-name/ba/backrest/service.nix
> @@ -0,0 +1,138 @@
> [...]
> +  backrestWrapped = symlinkJoin {
> +    name = "backrest-wrapped";
> +    paths = [ cfg.package ];
> +    nativeBuildInputs = [ makeBinaryWrapper ];
> +    postBuild = ''
> +      wrapProgram $out/bin/backrest \
> +        ${
> +          lib.optionalString (cfg.extraPackages != [ ]) "--prefix PATH : ${lib.makeBinPath cfg.extraPackages}"

Test that `extraPackages` work with a simple hook in the nixos test.
