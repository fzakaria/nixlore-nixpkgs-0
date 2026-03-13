From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use explicit substitution instead of substituteAll
Date: Fri, 13 Mar 2026 13:41:23 +0000
Message-ID: <485294.rc2931272607@nixpkgs.nixlore.dev>
In-Reply-To: <485294.patch.499232e57b13@nixpkgs.nixlore.dev>
References: <485294@nixpkgs.nixlore.dev> <485294.patch.499232e57b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485294#discussion_r2931272607
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -58,10 +58,18 @@ runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
> [...]
> +    substitute ${./rustc-wrapper.sh} $out/bin/rustc \
> +      --replace-fail "@shell@" "${lib.escapeShellArg shell}" \
> +      --replace-fail "@sysrootFlag@" "${sysrootFlag}" \
> +      --replace-fail "@defaultArgs@" "${defaultArgs}" \
> +      --replace-fail "@prog@" "${rustc-unwrapped}/bin/rustc" \
> +      --replace-fail "@extraFlagsVar@" "NIX_RUSTFLAGS"
> +    substitute ${./rustc-wrapper.sh} $out/bin/rustdoc \
> +      --replace-fail "@shell@" "${lib.escapeShellArg shell}" \

I think this is the problem.  You're using escapeShellArg _and_ quoting.  Again, the purpose of using `escapeShellArg` is to escape for the build script, not the wrapper.  The idea is to get rid of the quotes.
