From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: make deno available to python dependents
Date: Fri, 05 Dec 2025 21:02:32 +0000
Message-ID: <466381.rc2593983398@nixpkgs.nixlore.dev>
In-Reply-To: <466381.rc2573284332@nixpkgs.nixlore.dev>
References: <466381@nixpkgs.nixlore.dev> <466381.rc2573284332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466381#discussion_r2593983398
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -38,6 +38,13 @@ python3Packages.buildPythonApplication rec {
> [...]
>        --replace-fail "if curl_cffi_version != (0, 5, 10) and not (0, 10) <= curl_cffi_version < (0, 14)" \
>        "if curl_cffi_version != (0, 5, 10) and not (0, 10) <= curl_cffi_version"
> +    ${lib.optionalString javascriptSupport ''
> +      # deno is required for full YouTube support (since 2025.11.12).
> +      # This makes yt-dlp find deno even if it is used as a python dependency, i.e. in kodiPackages.sendtokodi.
> +      # Crafted so people can replace deno with one of the other JS runtimes.
> +      substituteInPlace yt_dlp/utils/_jsruntime.py \
> +        --replace-fail "path = _determine_runtime_path(self._path, '${deno.meta.mainProgram}')" "path = '${lib.getExe deno}'"

I fixed my expression and can confirm it correctly works if people override deno with bun, nodejs, quickjs or quickjs-ng. The correct invocation: `nix build --impure --expr 'let pkgs = import ./default.nix {}; in pkgs.yt-dlp.override { deno = pkgs.bun; }'` (override instead of overrideAttrs 🙈).

This somehow fits perfectly. If the upstream code or something else changes, we will catch it (for deno) during a (re-)build.
Without this way, people that override deno with another JS engine will make yt-dlp invoke e.g. bun with cmdline flags for deno, which will break one way or another.

So I propose to indeed not apply this suggestion and use `deno.meta.mainProgram`. @SuperSandro2000 what do you want to see?
