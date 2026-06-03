From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Wed, 03 Jun 2026 07:40:19 +0000
Message-ID: <442017.rc3346741569@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3344831212@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3344831212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3346741569
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
> @@ -16,9 +16,22 @@ You can disable this hook’s behavior by setting `configurePhase` to a custom v
> [...]
> +
> +We choose `ON` and `OFF` as the canonical CMake boolean values for consistency in this setup hook.
> +Nevertheless, we don't strictly enforce this policy, but accommodate other CMake-supported boolean values with a set of helper Bash functions, such as [`canonicalizeCMakeBool`](#cmake-bash-helper-canonicalizeCMakeBool), [`cmakeBoolToBash`](#cmake-bash-helper-cmakeBoolToBash), and [`testCMakeBool`](#cmake-bash-helper-testCMakeBool).
> +
> +Boolean values from the `stdenv.mkDerivation` argument are automatically canonicalized when the command `jq` is available.
> +To enable such canonicalization, non-minimal-build `cmake` packages propagate the `jq` native build inputs.
> +To opt out such propagation, override as `cmake.override { jq = null; }` or use `cmakeMinimal`.
> +

Thank you for pointing out!

I'm reimplementing the JSON parsing and canonicalisation with a CMake script. This way we don't need to bring `jq` around.

Even if we would like to use `jq`, we should hard-code its path inside the setup hook with `replaceVars` or `makeSetupHook`.
