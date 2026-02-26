From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: fix for Darwin
Date: Thu, 26 Feb 2026 19:24:41 +0000
Message-ID: <491927.rc2860889673@nixpkgs.nixlore.dev>
In-Reply-To: <491927.patch.441b1142405d@nixpkgs.nixlore.dev>
References: <491927@nixpkgs.nixlore.dev> <491927.patch.441b1142405d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491927#discussion_r2860889673
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -24,6 +24,19 @@ stdenv.mkDerivation {
> [...]
> +    # string literal with '/' so that any absolute path (e.g. /nix/store/...)
> +    # passes the startsWith check. This works across obfuscated versions because
> +    # the literal string '/Applications' is stable even when variable names change.
> +    local indexJs="$out/Applications/LM Studio.app/Contents/Resources/app/.webpack/main/index.js"
> +    substituteInPlace "$indexJs" --replace-quiet "'/Applications'" "'/'"
> +
> +    # Re-sign the app bundle after patching, otherwise macOS reports it as damaged
> +    /usr/bin/codesign --force --deep --sign - "$out/Applications/LM Studio.app"

I see us using `sigtool` here instead of an absolute path: nixpkgs/pkgs/development/tools/godot/common.nix
