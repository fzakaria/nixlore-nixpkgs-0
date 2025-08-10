From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jump: add shell completion for bash, zsh, fish
Date: Sun, 10 Aug 2025 11:17:36 +0000
Message-ID: <432450.rc2265236260@nixpkgs.nixlore.dev>
In-Reply-To: <432450.patch.cd4aef9809d1@nixpkgs.nixlore.dev>
References: <432450@nixpkgs.nixlore.dev> <432450.patch.cd4aef9809d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432450#discussion_r2265236260
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jump/package.nix b/pkgs/by-name/ju/jump/package.nix
> @@ -27,6 +30,11 @@ buildGoModule rec {
> 
>    postInstall = ''
>      installManPage man/j.1 man/jump.1
> +
> +    installShellCompletion --cmd jump \
> +       --bash <($out/bin/jump shell bash) \
> +       --fish <($out/bin/jump shell fish) \
> +       --zsh <($out/bin/jump shell zsh) \

```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd jump \
       --bash <($out/bin/jump shell bash) \
       --fish <($out/bin/jump shell fish) \
       --zsh <($out/bin/jump shell zsh)
```
https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded
