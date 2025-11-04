From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Tue, 04 Nov 2025 06:50:42 +0000
Message-ID: <442017.rc2488910675@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc2488197464@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc2488197464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r2488910675
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
> @@ -16,9 +16,35 @@ You can disable this hook’s behavior by setting `configurePhase` to a custom v
> [...]
> +Flags like `-D<key>=<value>` will be prepended to the CMake command-line arguments.
> +
> +`ON` and `OFF` are chosen as the canonical CMake boolean values for the purpose of this setup hook.
> +The Bash helper function `canonicalizeCMakeBool` converts all CMake-supported boolean values to either `ON` or `OFF`, or return 1 if the input value is not supported.
> +
> +If `cmakeEntries[WITH_FOO]` is defined and `[[ cmakeEntryTypes[WITH_FOO] == BOOL ]]`,
> +one can determine the condition with `[[ -n "${cmakeEntries[WITH_FOO]}" ]]`.
> +When prepending to the flags, however, the value will become converted to either `ON` or `OFF`.

Ah! This paragraph is for the previous attempt of this PR (where we have `cmakeEntryTypes`) and is no longer relevant.

In that design, Bash function can construct a conditional expression from a boolean `cmakeEntries` element using `test -n` or `test -z`, which is what we expect when passing a Nix derivation argument to the Bash builder:
```bash
if [[ -n "${cmakeEntries[ENABLE_FOO]}" ]]; then
  # Do something when using -DENBLE_FOO=ON
else
  # Do something when using -DENBLE_FOO=OFF
fi
```

In the current design, one simply assigns `ON` or `OFF` to `"${cmakeEntries[ENABLE_FOO]}"`. `{ cmakeEntries.ENABLE_FOO = true; }` is translated to `cmakeEntries[ENABLE_FOO]` when `jq` is available. However, we don't strongly enforce this policy, but provide tooling to accommodate other CMake-supported boolean values. For example. one can use `testCMakeBool` to construct a Bash conditional expression:
```bash
if testCmakeBool "${cmakeEntries[ENABLE_FOO]}"; then
  # Do something when using -DENBLE_FOO=ON
else
  # Do something when using -DENBLE_FOO=OFF
fi
```

`testCMakeBool` will fail with non-zero exit status.
