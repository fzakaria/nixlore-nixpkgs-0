From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 16 Jun 2026 01:24:32 +0000
Message-ID: <531798.rc3417566089@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3417566089
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,82 @@
> [...]
> +    if stdenvNoCC.hostPlatform.isDarwin then
> +      "VSCodium.app/Contents/Resources/app/extensions"
> +    else
> +      "resources/app/extensions";
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    unzip

Why do you need `unzip` here?
