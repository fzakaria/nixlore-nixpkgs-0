From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 15 Oct 2025 19:15:26 +0000
Message-ID: <452275.rc2433681218@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2433638592@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2433638592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2433681218
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,67 +1,91 @@
> [...]
> -    mkdir -p $out/lib
> -    cp -r runtime $out/lib
> -    installShellCompletion contrib/completion/hx.{bash,fish,zsh}
> -    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
> -    cp contrib/Helix.desktop $out/share/applications
> -    cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
> -  '';
> +    propagatedBuildInputs = [

Speaking of the runtime closure I realized that with my changes all the derivations for each grammar are a separate dependency. Do you think it would be better instead if only the `runtimeDir` derivation was a runtime dependency? It should be enough using `cp` instead of `ln` I believe.
