From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 23 Jun 2026 15:37:38 +0000
Message-ID: <531798.rc3460985702@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3460985702
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,85 @@
> [...]
> +  sourceRoot =
> +    if stdenvNoCC.hostPlatform.isDarwin then
> +      "VSCodium.app/Contents/Resources/app/extensions"
> +    else
> +      "resources/app/extensions";
> +
> +  nativeBuildInputs = [
> +    makeWrapper

Nit: any reason to use a shell wrapper over the (usually preferred) binary wrapper?

```suggestion
    makeBinaryWrapper
```
