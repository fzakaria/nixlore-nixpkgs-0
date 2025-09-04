From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] globus-cli: init at 3.36.0
Date: Thu, 04 Sep 2025 18:31:01 +0000
Message-ID: <440141.rc2323102981@nixpkgs.nixlore.dev>
In-Reply-To: <440141.patch.b102c5b9af71@nixpkgs.nixlore.dev>
References: <440141@nixpkgs.nixlore.dev> <440141.patch.b102c5b9af71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440141#discussion_r2323102981
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    PATH=$PATH:$out/bin
> +    mkdir -p completions/{bash,zsh}
> +    globus --bash-completer > completions/bash/globus
> +    globus --zsh-completer > completions/zsh/_globus
> +    installShellCompletion \
> +      --bash completions/bash/globus \
> +      --zsh completions/zsh/_globus
> +  '';

just use `$out/bin/globus` directly + limit it to cases when buildPlatform can execute hostPlatform executables: https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded
