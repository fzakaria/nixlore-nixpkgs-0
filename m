From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Sun, 09 Nov 2025 21:28:52 +0000
Message-ID: <453185.rc2508335881@nixpkgs.nixlore.dev>
In-Reply-To: <453185.rc2508312630@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev> <453185.rc2508312630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#discussion_r2508335881
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -347,38 +369,111 @@ let
> [...]
>          stringOrDefault = str: def: if str == "" then def else str;
> +
> +        # Sanitize path to create a valid credential tag (same as in genLoadCredentialForJqSecretsReplacementSnippet)
> +        sanitizePath =
> +          path: lib.stringAsChars (c: if builtins.match "[a-zA-Z0-9_.#=!-]" c != null then c else "_") path;
> +
> +        # Generate credential tag for a given index and path
> +        credentialTag = index: path: "${toString index}_${sanitizePath (secrets.${path}.${attr})}";

No functional difference of course, but in case someone needs to debug something it will be clear which secret is which one instead of having just a directory with some ascending numbers
