From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler-cli: init at 0.19.7
Date: Thu, 07 May 2026 15:23:02 +0000
Message-ID: <509081.rc3202623592@nixpkgs.nixlore.dev>
In-Reply-To: <509081.patch.ca6b1f25877c@nixpkgs.nixlore.dev>
References: <509081@nixpkgs.nixlore.dev> <509081.patch.ca6b1f25877c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509081#discussion_r3202623592
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler-cli/package.nix b/pkgs/by-name/gi/gitbutler-cli/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  # Place helper binaries alongside `but` so it can find them at runtime
> +  postInstall = ''
> +    mkdir -p $out/libexec/gitbutler-cli
> +    mv $out/bin/but $out/libexec/gitbutler-cli/but
> +    mv $out/bin/gitbutler-git-askpass $out/libexec/gitbutler-cli/gitbutler-git-askpass
> +    mv $out/bin/gitbutler-git-setsid $out/libexec/gitbutler-cli/gitbutler-git-setsid
> +    makeWrapper $out/libexec/gitbutler-cli/but $out/bin/but
> +  '';

Maybe you also want to generate shell completions.
```shell
export HOME="$TMPDIR"
mkdir -p $out/share/bash-completion/completions/
$out/bin/but completions bash > $out/share/bash-completion/completions/but.bash
mkdir -p $out/share/zsh/site-functions/
$out/bin/but completions zsh > $out/share/zsh/site-functions/_but
```
