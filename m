From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] basedpyright: 1.39.8 -> 1.40.2
Date: Mon, 23 Nov 2026 14:48:12 +0000
Message-ID: <591458.rc4667398737@nixpkgs.nixlore.dev>
In-Reply-To: <591458.patch.eb4c4ddc7fa0@nixpkgs.nixlore.dev>
References: <591458@nixpkgs.nixlore.dev> <591458.patch.eb4c4ddc7fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591458#discussion_r4667398737
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -16,40 +20,75 @@
> [...]
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/basedpyright \
> +      --add-flags $pkg/index.js
> +    makeWrapper ${lib.getExe nodejs} $out/bin/basedpyright-langserver \
> +      --add-flags $pkg/langserver.index.js
> +
> +    runHook postInstall
>    '';

fsevents needs to be copied to the package output on Darwin because of native file watching.
basedpyright uses it as an [optional](https://github.com/DetachHead/basedpyright/blob/v1.40.2/packages/pyright/package.json#L24-L26) and [external](https://github.com/DetachHead/basedpyright/blob/v1.40.2/packages/pyright/rspack.config.js#L38-L40) dependency.
Suggested code (untested but reviewed)
 ```nix
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/lib/node_modules/basedpyright/node_modules
     cp -rL packages/pyright/node_modules/fsevents $out/lib/node_modules/basedpyright/node_modules/
   '';
 ```
Assisted-by: Pi coding agent with Claude Opus 5.5 for code generation and review of this PR.
