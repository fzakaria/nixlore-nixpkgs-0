From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-clasp: fix postInstall rm on missing symlinks
Date: Mon, 05 Jan 2026 04:11:51 +0000
Message-ID: <476952.rc2660235737@nixpkgs.nixlore.dev>
In-Reply-To: <476952.patch.9f0290b050ab@nixpkgs.nixlore.dev>
References: <476952@nixpkgs.nixlore.dev> <476952.patch.9f0290b050ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476952#discussion_r2660235737
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-clasp/package.nix b/pkgs/by-name/go/google-clasp/package.nix
> @@ -19,9 +19,9 @@ buildNpmPackage rec {
> [...]
>    # `npm run build` tries installing clasp globally
>    npmBuildScript = [ "compile" ];
> -  # Remove dangling symlink of a dependency
> +  # Remove dangling symlinks if they exist (npm prune may have already removed them)
>    postInstall = ''
> -    rm $out/lib/node_modules/@google/clasp/node_modules/.bin/sshpk-{verify,sign,conv}
> +    rm -f $out/lib/node_modules/@google/clasp/node_modules/.bin/sshpk-{verify,sign,conv}
>    '';

You can simply drop this
