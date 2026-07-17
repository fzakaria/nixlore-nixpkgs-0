From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: fix build on Darwin
Date: Fri, 17 Jul 2026 04:54:46 +0000
Message-ID: <542813.rc3600453935@nixpkgs.nixlore.dev>
In-Reply-To: <542813.patch.c7b2ad1cf7b3@nixpkgs.nixlore.dev>
References: <542813@nixpkgs.nixlore.dev> <542813.patch.c7b2ad1cf7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542813#discussion_r3600453935
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -93,6 +93,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ln -s themes~nix~case~hack~1 packages/component-library/src/themes
> +    mkdir -p packages/desktop-client/src/style/themes
> +    cp \
> +      packages/component-library/src/themes~nix~case~hack~1/dark.css \
> +      packages/component-library/src/themes~nix~case~hack~1/light.css \
> +      packages/component-library/src/themes~nix~case~hack~1/midnight.css \
> +      packages/component-library/src/themes~nix~case~hack~1/palette.css \
> +      packages/desktop-client/src/style/themes/

The Darwin workaround hard-codes `themes~nix~case~hack~1` and assumes the case-hack directory exists on all Darwin builders. On case-sensitive APFS (or if Nix picks a different `~nix~case~hack~N` suffix), this will fail (`ln`/`cp` source missing) and can break otherwise-working Darwin builds. Consider detecting the actual `themes~nix~case~hack~*` directory if present, otherwise fall back to the normal `themes` directory, and only create the `themes` symlink when it doesn’t already exist.
