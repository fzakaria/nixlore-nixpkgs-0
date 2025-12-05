From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: 0.15.3 -> 0.20.0
Date: Fri, 05 Dec 2025 00:10:59 +0000
Message-ID: <466260.rc2590996443@nixpkgs.nixlore.dev>
In-Reply-To: <466260.rc2580982613@nixpkgs.nixlore.dev>
References: <466260@nixpkgs.nixlore.dev> <466260.rc2580982613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466260#discussion_r2590996443
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upterm/package.nix b/pkgs/by-name/up/upterm/package.nix
> @@ -30,8 +30,14 @@ buildGoModule rec {
>      # force go to build for build arch rather than host arch during cross-compiling
>      CGO_ENABLED=0 GOOS= GOARCH= go run cmd/gendoc/main.go
>      installManPage etc/man/man*/*
> -    installShellCompletion --bash --name upterm.bash etc/completion/upterm.bash_completion.sh
> -    installShellCompletion --zsh --name _upterm etc/completion/upterm.zsh_completion
> +    # Workaround: upterm wants to write an empty log file to $HOME/.local/state/upterm/upterm.log which is not allowed
> +    export HOME=/tmp

Thank you very much!
