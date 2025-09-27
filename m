From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gemini-cli-bin: 0.6.0 -> 0.6.1
Date: Sat, 27 Sep 2025 23:37:41 +0000
Message-ID: <446606.rc2384388604@nixpkgs.nixlore.dev>
In-Reply-To: <446606.patch.61b24e7ac545@nixpkgs.nixlore.dev>
References: <446606@nixpkgs.nixlore.dev> <446606.patch.61b24e7ac545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446606#discussion_r2384388604
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
> @@ -36,11 +33,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +  nativeInstallCheckInputs = [
> +    writableTmpDirAsHomeHook
>    ];
> +  # versionCheckHook cannot be used because the reported version might be incorrect (e.g., 0.6.1 returns 0.6.0).
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    [[ "$("$out/bin/gemini" mcp list)" == 'No MCP'* ]]

Why was checking for the `mcp list` output 'No MCP' chosen as the check condition?
I think a simple `"$out/bin/gemini" -v` would work as it returns a status code of 0.
