From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gemini-cli-bin: 0.6.0 -> 0.6.1
Date: Sun, 28 Sep 2025 05:14:05 +0000
Message-ID: <446606.rc2384500200@nixpkgs.nixlore.dev>
In-Reply-To: <446606.rc2384395596@nixpkgs.nixlore.dev>
References: <446606@nixpkgs.nixlore.dev> <446606.rc2384395596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446606#discussion_r2384500200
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

Reverted the `nix-update-script` replacement in https://github.com/NixOS/nixpkgs/compare/ef1e598f5f31025654d03a2cb53860227495cb89..98b0875a91dbcea458b94744fe3af1a7a780d756
