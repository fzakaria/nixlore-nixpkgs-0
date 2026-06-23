From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 23 Jun 2026 15:55:33 +0000
Message-ID: <531798.rc3461100384@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3461100384
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,85 @@
> [...]
> +    mkdir -p "$out/lib/extensions/node_modules"
> +    cp -r node_modules/typescript "$out/lib/extensions/node_modules/typescript"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.initialization =
> +    runCommand "vscode-langservers-extracted-initialization"

Q: is this test likely to be faster to build locally than to download from a substituter? If so, you may prefer to use `runCommandLocal`.
