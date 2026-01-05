From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: fix for structuredAttrs
Date: Mon, 05 Jan 2026 17:43:29 +0000
Message-ID: <473943.rc2662312675@nixpkgs.nixlore.dev>
In-Reply-To: <473943.patch.978949a3c87c@nixpkgs.nixlore.dev>
References: <473943@nixpkgs.nixlore.dev> <473943.patch.978949a3c87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473943#discussion_r2662312675
X-GitHub-Login: philiptaron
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

Sadly, `--subst-var-by` has no failure detection, which is not what I expected. That's why `replaceVars` uses `--replace-fail` with `@bash@`.
