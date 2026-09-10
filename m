From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Thu, 10 Sep 2026 14:39:14 +0000
Message-ID: <552262.rc3980240913@nixpkgs.nixlore.dev>
In-Reply-To: <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3980240913
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd omp \
> +      ${lib.concatMapStringsSep " " (sh: "--${sh} <($out/bin/omp completions ${sh})") [
> +        "bash"
> +        "zsh"
> +        "fish"
> +      ]}

```suggestion
      --bash <($out/bin/omp completions bash) \
      --fish <($out/bin/omp completions fish) \
      --zsh <($out/bin/omp completions zsh)

```
nit. using nix for this makes it less readable imo. When I was refactoring yesterday before you picked this up, I'd made it this. Feel free to ignore.
