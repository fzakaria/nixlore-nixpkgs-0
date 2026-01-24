From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: fix for structuredAttrs
Date: Sat, 24 Jan 2026 10:24:59 +0000
Message-ID: <473943.rc2724018060@nixpkgs.nixlore.dev>
In-Reply-To: <473943.rc2662312675@nixpkgs.nixlore.dev>
References: <473943@nixpkgs.nixlore.dev> <473943.rc2662312675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473943#discussion_r2724018060
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
> @@ -44,9 +41,13 @@ let
> [...]
> -        substituteAll ${./wrapper.sh} $out/bin/bindgen
> +        cincludes="$(< ${clang}/nix-support/cc-cflags) $(< ${clang}/nix-support/libc-cflags)"
> +        cxxincludes="$(< ${clang}/nix-support/libcxx-cxxflags)"
> +        substitute ${./wrapper.sh} $out/bin/bindgen \
> +          --subst-var-by bash "${bash}" \
> +          --subst-var-by cxxincludes "$cxxincludes" \
> +          --subst-var-by cincludes "$cincludes" \
> +          --subst-var-by unwrapped "${rust-bindgen-unwrapped}"

Changed the substitution to use `--replace-fail` directly instead, and rebased to resolve merge conflicts.
