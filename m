From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttt: init at 1.8.0
Date: Sun, 11 Oct 2026 10:18:35 +0000
Message-ID: <566783.rc4241199007@nixpkgs.nixlore.dev>
In-Reply-To: <566783.rc4205284991@nixpkgs.nixlore.dev>
References: <566783@nixpkgs.nixlore.dev> <566783.rc4205284991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566783#discussion_r4241199007
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttt/package.nix b/pkgs/by-name/tt/ttt/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  subPackages = [ "cmd/ttt" ];
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \

Half of the example from this query are not about indexing the executable via `$out/bin/${finalAttrs.meta.mainProgram}`. Even then, 100 files is hardly considered are widely used when something like `finalAttrs: {` appears within ~23.7K files.

There are plenty of example of pattern that were present in our repository that we have been eliminating over time. Such things include use of old hash format (e.g. `sha256`), `python.pkgs` over `pythonPackages`, use of plain `rec` (that we are moving to `finalAttrs`, `name` over `pname`+`version`, `meta = with lib;`, and more.

The issue with having `meta.mainProgram` has part of one of the phase is that it creates fragility. If something decide to change the `mainProgram`, there is unwanted side-effects, while `mainProgram` is supposed to be a `meta` attribute.
