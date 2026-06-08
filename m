From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:13:06 +0000
Message-ID: <525997.rc3376659541@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376659541
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/package.nix b/pkgs/by-name/pr/prototools/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      installShellCompletion --cmd prototext \
> +        --bash <(PROTOTEXT_COMPLETE=bash $out/bin/prototext) \
> +        --zsh  <(PROTOTEXT_COMPLETE=zsh  $out/bin/prototext) \
> +        --fish <(PROTOTEXT_COMPLETE=fish $out/bin/prototext)
> +      # prototext-gen-man calls create_dir_all internally; no mkdir needed.
> +      $out/bin/prototext-gen-man $out/share/man/man1
> +    '';

`prototext-gen-man` is executed without setting reproducibility-related env vars (e.g., `SOURCE_DATE_EPOCH`, `LC_ALL`). In the same PR, `protoscan` pins these to make man page output reproducible; doing the same here would reduce the risk of non-deterministic build outputs across builders/locales.
