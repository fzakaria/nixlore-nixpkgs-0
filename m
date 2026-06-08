From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 12:02:27 +0000
Message-ID: <525997.rc3373014119@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373014119
X-GitHub-Login: copilot-pull-request-reviewer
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

The manpage destination directory (`$out/share/man/man1`) is not created before invoking `prototext-gen-man`. If the generator does not create it itself, this will fail at install time. Create the directory (e.g., `mkdir -p $out/share/man/man1`) before running the generator.
