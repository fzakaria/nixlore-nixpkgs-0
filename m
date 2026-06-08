From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 13:36:24 +0000
Message-ID: <525997.rc3373607390@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373014119@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373014119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373607390
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/package.nix b/pkgs/by-name/pr/prototools/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      installShellCompletion --cmd prototext \
> +        --bash <(PROTOTEXT_COMPLETE=bash $out/bin/prototext) \
> +        --zsh  <(PROTOTEXT_COMPLETE=zsh  $out/bin/prototext) \
> +        --fish <(PROTOTEXT_COMPLETE=fish $out/bin/prototext)
> +      $out/bin/prototext-gen-man $out/share/man/man1
> +    '';

Added a comment to clarify that the directory is created by the generator.
