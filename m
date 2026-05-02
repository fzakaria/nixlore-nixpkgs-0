From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 02 May 2026 10:48:02 +0000
Message-ID: <515825.rc3176521428@nixpkgs.nixlore.dev>
In-Reply-To: <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev> <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#discussion_r3176521428
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = {
> +    description = "`elm make` in watch mode. Fast and reliable";
> +    homepage = "https://github.com/lydell/elm-watch";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];
> +    mainProgram = "elm-watch";
> +    platforms = lib.platforms.all;

`meta.platforms = lib.platforms.all;` overrides `buildNpmPackage`'s default (which already constrains platforms to `nodejs.meta.platforms`). Marking this as `all` can make the package appear available on platforms where Node.js (or dependencies) aren't supported. Suggest dropping this attribute (let `buildNpmPackage` fill it) or setting it to the same platforms as Node.js.
