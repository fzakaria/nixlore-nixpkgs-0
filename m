From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Tue, 02 Jun 2026 22:26:15 +0000
Message-ID: <442017.rc3344831212@nixpkgs.nixlore.dev>
In-Reply-To: <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3344831212
X-GitHub-Login: SomeoneSerge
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

Oof adding `jq` to `cmake`'s closure sounds like a huge deal tbh. It currently certainly isn't:

```bash
$ nix path-info --derivation --recursive nixpkgs#cmake nixpkgs#stdenv.cc nixpkgs#stdenv | grep -- -jq | wc -l
0
```

That said idk what else could we do about this, `JSON` is just a really terrible choice for our use-case...
