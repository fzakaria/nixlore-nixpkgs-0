From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Fri, 14 Aug 2026 14:34:53 +0000
Message-ID: <552347.rc3784624009@nixpkgs.nixlore.dev>
In-Reply-To: <552347.patch.424cb5bde295@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev> <552347.patch.424cb5bde295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#discussion_r3784624009
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -24,6 +28,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    ++ lib.optionals withImport [ "import" ]
> +    ++ lib.optionals withLSP [ "lsp" ];
> +
> +  checkFlags = [
> +    # set to false because it fails a test
> +    # see this issue https://github.com/cooklang/cookcli/issues/440
> +    "--skip=test_help_output"
> +  ];

This could be removed with the next release

https://github.com/cooklang/cookcli/pull/444/changes#diff-fa5189d479a4d41c181866eee44ab65e00b1dcd8a1e98cca5c2dcf40dcf82f98L319
