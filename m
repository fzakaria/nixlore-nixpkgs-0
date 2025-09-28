From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gemini-cli-bin: 0.6.0 -> 0.6.1
Date: Sun, 28 Sep 2025 00:09:18 +0000
Message-ID: <446606.rc2384395596@nixpkgs.nixlore.dev>
In-Reply-To: <446606.patch.61b24e7ac545@nixpkgs.nixlore.dev>
References: <446606@nixpkgs.nixlore.dev> <446606.patch.61b24e7ac545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446606#discussion_r2384395596
X-GitHub-Login: ljxfstorm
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

I personally prefer the old update script because it has much fewer dependencies, is simpler to run manually and returns in seconds without creating temporary files.
That said, I'm unfamiliar with the commutiy conventions or recommended practices about `updateScript`.
Do you have any good references or links you could point me to?
