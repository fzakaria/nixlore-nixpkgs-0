From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: make deno available to python dependents
Date: Sun, 30 Nov 2025 01:20:15 +0000
Message-ID: <466381.rc2573284332@nixpkgs.nixlore.dev>
In-Reply-To: <466381.patch.89b0cab3ee8f@nixpkgs.nixlore.dev>
References: <466381@nixpkgs.nixlore.dev> <466381.patch.89b0cab3ee8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466381#discussion_r2573284332
X-GitHub-Login: Aleksanaa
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

```suggestion
        --replace-fail "path = _determine_runtime_path(self._path, 'deno')" "path = '${lib.getExe deno}'"
```

Should refer to upstream code, not ours
