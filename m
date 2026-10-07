From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkinstall: 1.6.2 -> 1.8.3
Date: Wed, 07 Oct 2026 22:20:22 +0000
Message-ID: <571491.rc4212601102@nixpkgs.nixlore.dev>
In-Reply-To: <571491.patch.2e28f9685592@nixpkgs.nixlore.dev>
References: <571491@nixpkgs.nixlore.dev> <571491.patch.2e28f9685592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571491#discussion_r4212601102
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkinstall/package.nix b/pkgs/by-name/ch/checkinstall/package.nix
> @@ -74,14 +72,35 @@ stdenv.mkDerivation rec {
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    # The sandbox has no /var/tmp, which is where checkinstall puts its
> +    # scratch files by default.
> +    mkdir -p "$NIX_BUILD_TOP/ck-tmp"
> +    sed "s|^BASE_TMP_DIR=.*|BASE_TMP_DIR=$NIX_BUILD_TOP/ck-tmp|" \
> +      $out/lib/checkinstall/checkinstallrc-dist > "$NIX_BUILD_TOP/checkinstallrc"

```suggestion
    sed "s|^BASE_TMP_DIR=/var/tmp|BASE_TMP_DIR=$TMPDIR|" \
      $out/lib/checkinstall/checkinstallrc-dist > "$NIX_BUILD_TOP/checkinstallrc"
```

the "sandbox" comment is misleading: even if you built with sandboxing disabled, the same concern would apply -- it's one of the reasons to use `TMPDIR` instead of hardcoding a path to begin with.

if you use TMPDIR, you can actually just fold this into other substitution you apply to this file, in postPatch (just leave `'$TMPDIR'` unexpanded there).
