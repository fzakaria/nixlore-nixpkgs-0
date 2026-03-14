From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 20:44:34 +0000
Message-ID: <499915.rc2935804787@nixpkgs.nixlore.dev>
In-Reply-To: <499915.patch.778ea4af9227@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev> <499915.patch.778ea4af9227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#discussion_r2935804787
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-unwrapped/darwin.nix b/pkgs/by-name/st/steam-unwrapped/darwin.nix
> @@ -0,0 +1,93 @@
> [...]
> +    runHook preInstallCheck
> +
> +    test -d "$out/Applications/Steam.app"
> +    test -x "$out/bin/steam"
> +    test -f "$out/Applications/Steam.app/Contents/MacOS/steam_osx"
> +
> +    ${file}/bin/file "$out/Applications/Steam.app/Contents/MacOS/steam_osx" | grep -F "arm64"
> +

The install check hard-requires `file ... | grep -F "arm64"`, but `meta.platforms` includes both `aarch64-darwin` and `x86_64-darwin`. This makes the check (and potentially the build) reject a valid x86_64-only upstream binary, and is also fragile if `file` output format changes. Consider checking for either architecture (or conditioning the expectation on `stdenv.hostPlatform`), or dropping the architecture assertion if the goal is just to ensure it is a Mach-O executable.
