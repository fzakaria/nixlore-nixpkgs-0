From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Sat, 20 Jun 2026 20:00:43 +0000
Message-ID: <531798.rc3447421640@nixpkgs.nixlore.dev>
In-Reply-To: <531798.rc3447389506@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.rc3447389506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3447421640
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,83 @@
> [...]
> +      "VSCodium.app/Contents/Resources/app/extensions"
> +    else
> +      "resources/app/extensions";
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ]
> +  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin unzip;

Because only on macOS the source of the derivation `pkgs.vscodium` is a zip archive:

https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/applications/editors/vscode/vscodium.nix#L26

https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/applications/editors/vscode/vscodium.nix#L54-L57

Probably worth noting this in a comment.
