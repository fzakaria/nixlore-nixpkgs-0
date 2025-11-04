From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Tue, 04 Nov 2025 00:00:16 +0000
Message-ID: <442017.rc2488197464@nixpkgs.nixlore.dev>
In-Reply-To: <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r2488197464
X-GitHub-Login: ttuegel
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

Do we have a motivating example in mind where we would use this in Bash?
