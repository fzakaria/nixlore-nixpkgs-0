From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:10 +0000
Message-ID: <482922.rc2719660342@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660342
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -10,103 +10,228 @@ let
> [...]
> +    # Private key (v2.0+) - direct configuration
> +    ${lib.optionalString (cfg.auth.privateKey != "") ''
> +      echo 'PERIPHERY_PRIVATE_KEY=${cfg.auth.privateKey}' >> "$ENV_FILE"
> +    ''}
> +
> +    # Core public keys (v2.0+) - direct configuration (may include file: prefixes)
> +    ${lib.optionalString (cfg.auth.corePublicKeys != [ ]) ''
> +      echo 'PERIPHERY_CORE_PUBLIC_KEYS=${lib.concatStringsSep "," cfg.auth.corePublicKeys}' >> "$ENV_FILE"

Similar to the privateKey issue, this line should properly escape the concatenated string value. If any of the public keys contain special characters, they could be misinterpreted when the environment file is loaded. Use proper shell escaping for the entire value.
```suggestion
      printf 'PERIPHERY_CORE_PUBLIC_KEYS=%s\n' ${lib.escapeShellArg (lib.concatStringsSep "," cfg.auth.corePublicKeys)} >> "$ENV_FILE"
```
