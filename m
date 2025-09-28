From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gemini-cli-bin: 0.6.0 -> 0.6.1
Date: Sun, 28 Sep 2025 06:34:18 +0000
Message-ID: <446606.rc2384655670@nixpkgs.nixlore.dev>
In-Reply-To: <446606.rc2384395596@nixpkgs.nixlore.dev>
References: <446606@nixpkgs.nixlore.dev> <446606.rc2384395596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446606#discussion_r2384655670
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
> @@ -36,11 +33,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    runHook preInstallCheck
> +
> +    [[ "$("$out/bin/gemini" mcp list)" == 'No MCP'* ]]
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script {

Thank you for your consideration. I've restored the package to the `nix-update-script` style: https://github.com/NixOS/nixpkgs/compare/98b0875a91dbcea458b94744fe3af1a7a780d756..61b24e7ac5450bcd9683ae2bbd0ffec00966b69e

Note that this includes a minor regex adjustment from the original patch: 

```diff
- extraArgs = [ "--version-regex=^v([0-9\.]+)$" ];
+ extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
```
