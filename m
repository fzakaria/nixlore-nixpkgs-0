From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix interpreter paths in contrib scripts
Date: Sat, 22 Aug 2026 20:50:39 +0000
Message-ID: <553198.rc3836986209@nixpkgs.nixlore.dev>
In-Reply-To: <553198.rc3823096386@nixpkgs.nixlore.dev>
References: <553198@nixpkgs.nixlore.dev> <553198.rc3823096386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553198#discussion_r3836986209
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -353,6 +353,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
> +  ''
> +
> +  + lib.optionalString perlSupport ''
> +
> +    substituteInPlace $out/share/git/contrib/git-jump/git-jump \
> +      --replace-fail "perl -ne '" "${lib.getExe perlPackages.perl} -ne '" \
> +      --replace-fail "perl -pe '" "${lib.getExe perlPackages.perl} -pe '"

Switched to makeWrapper, and updated to only install it when `perl` is enabled.
