From: "kaasboteram" <kaasboteram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob-nvim: init at 4.1.6
Date: Fri, 12 Dec 2025 06:44:37 +0000
Message-ID: <469880.rc2613115537@nixpkgs.nixlore.dev>
In-Reply-To: <469880.rc2612019125@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev> <469880.rc2612019125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880#discussion_r2613115537
X-GitHub-Login: kaasboteram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bob-nvim/package.nix b/pkgs/by-name/bo/bob-nvim/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd bob \
> +      --bash <($out/bin/bob complete bash) \
> +      --fish <($out/bin/bob complete fish) \
> +      --zsh <($out/bin/bob complete zsh) \
> +      --nushell <($out/bin/bob complete nushell)
> +  '';

This is an example given in the [Nixpkgs documentation for `installShellCompletion`](https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded)
```nix
{
  nativeBuildInputs = [ installShellFiles ];
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    # using process substitution
    installShellCompletion --cmd foobar \
      --bash <($out/bin/foobar --bash-completion) \
      --fish <($out/bin/foobar --fish-completion) \
      --nushell <($out/bin/foobar --nushell-completion) \
      --zsh <($out/bin/foobar --zsh-completion)
  '';
}
```
which is exactly what I currently do. Also I'm not entirely sure what advantages using that alternative pattern has over doing it this way.
