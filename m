From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gemini-cli-bin: 0.6.0 -> 0.6.1
Date: Sun, 28 Sep 2025 05:13:14 +0000
Message-ID: <446606.rc2384499878@nixpkgs.nixlore.dev>
In-Reply-To: <446606.rc2384388604@nixpkgs.nixlore.dev>
References: <446606@nixpkgs.nixlore.dev> <446606.rc2384388604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446606#discussion_r2384499878
X-GitHub-Login: kachick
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

Agreed, it seems a simple and stable way for this package.
Updated in replaced commit https://github.com/NixOS/nixpkgs/pull/446606/commits/6a51c2d41c3064dede952736facb0d23f89556dc
