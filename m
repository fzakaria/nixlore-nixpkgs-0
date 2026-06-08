From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:29:37 +0000
Message-ID: <525997.rc3376722922@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376659541@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376659541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376722922
X-GitHub-Login: douzebis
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

Fixed. Added SOURCE_DATE_EPOCH=0 LC_ALL=C when invoking prototext-gen-man, consistent with the same fix applied to protoscan-gen-man.
