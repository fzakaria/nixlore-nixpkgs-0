From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Mon, 10 Aug 2026 10:09:36 +0000
Message-ID: <545903.rc3748512659@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3700519274@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3700519274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3748512659
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -913,107 +913,210 @@ stdenv.mkDerivation {
> [...]
> +A [string](#executable-file) or [list of strings](#list-of-script--arguments) as described in the above linked sections
> +
> +##### `attrPath` (string, optional)
> +
> +A string containing the canonical attribute path for the package.
> +If present, it will be passed to the update script instead of the attribute path on which the package was discovered during Nixpkgs traversal.
> +
> +##### `supportedFeatures` (list, optional)

Yes, that is only used for combinators. `update.nix` reads stdout when the script declares `commit` feature but since `sequence` combines multiple scripts, we need to ensure only one of them writes to `stdout` when the `commit` feature is used.
