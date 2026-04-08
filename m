From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Wed, 08 Apr 2026 08:26:06 +0000
Message-ID: <504293.rc3050084715@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3040853170@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3040853170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3050084715
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -166,13 +176,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      (fetchNpmDeps {
> +        name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
> +        src =
> +          if builtins.isNull finalAttrs.patches || builtins.length finalAttrs.patches <= 0 then
> +            finalAttrs.src
> +          else
> +            # A bit of a hack, but if the package*.json files are patched,
> +            # fetchNpmDeps will be out of sync

Everyone I have asked seems to have questions about this line since it lacks immediate intuition for “why”.
