From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-chameleon-gnupg: install man pages and shell completions
Date: Sat, 29 Aug 2026 17:56:34 +0000
Message-ID: <519267.rc3887269415@nixpkgs.nixlore.dev>
In-Reply-To: <519267.patch.91e1f89f4918@nixpkgs.nixlore.dev>
References: <519267@nixpkgs.nixlore.dev> <519267.patch.91e1f89f4918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519267#discussion_r3887269415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
> @@ -55,6 +59,12 @@ rustPlatform.buildRustPackage rec {
>      chmod +x $out/bin/gpgconf
>      ln -s gpg $out/bin/gpg2
>      ln -s ${lib.getExe' gnupg "gpg"} $out/bin/gpg-g10code
> +
> +    # Install man pages and shell completions.
> +    installManPage ${env.ASSET_OUT_DIR}/man-pages/*.1
> +    installShellCompletion --bash ${env.ASSET_OUT_DIR}/shell-completions/${meta.mainProgram}.bash

I don't like how `meta.mainProgram` is used here. This is very similar to the topic discussed here:

- https://github.com/NixOS/nixpkgs/issues/310373

Also, you can use a single `installShellCompletion` invocation, which would make this a bit more elegant IMO.
