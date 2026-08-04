From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Tue, 04 Aug 2026 22:48:28 +0000
Message-ID: <545903.rc3716710775@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3700519274@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3700519274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3716710775
X-GitHub-Login: doronbehar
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

> It seems [there is also](https://github.com/NixOS/nixpkgs/blob/ccdb97fdbee71215dbcff68dcab5ea9991020651/pkgs/common-updater/combinators.nix#L24) a `silent` feature. Probably we should document it, maybe in a future PR?

If I understand correctly, it seems to me that unless `commit` feature is declared, `update.nix` assumes the script is 'silent', and the output of it is ignored.
