From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Sun, 09 Nov 2025 20:39:27 +0000
Message-ID: <453185.rc2508312630@nixpkgs.nixlore.dev>
In-Reply-To: <453185.patch.b615f1825dd7@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev> <453185.patch.b615f1825dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#discussion_r2508312630
X-GitHub-Login: dotlambda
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

Is there an actual reason to also include the path here?
