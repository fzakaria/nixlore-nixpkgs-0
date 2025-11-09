From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Sun, 09 Nov 2025 20:39:43 +0000
Message-ID: <453185.rc2508312713@nixpkgs.nixlore.dev>
In-Reply-To: <453185.patch.b615f1825dd7@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev> <453185.patch.b615f1825dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#discussion_r2508312713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -347,38 +369,111 @@ let
> [...]
> +          inherit_errexit_enabled=0
> +          shopt -pq inherit_errexit && inherit_errexit_enabled=1
> +          shopt -s inherit_errexit
> +        ''
> +        + concatStringsSep "\n" (
> +          imap1 (index: name: ''
> +            secret${toString index}=$(<${credentialPath index name})
> +            export secret${toString index}

```suggestion
            export secret${toString index}=$(<${credentialPath index name})
```
