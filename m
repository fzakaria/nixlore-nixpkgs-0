From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:09 +0000
Message-ID: <482922.rc2719660326@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660326
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -10,103 +10,228 @@ let
> [...]
> +    ''}
> +    ${lib.optionalString (cfg.passkeys != [ ]) ''
> +      printf 'PERIPHERY_PASSKEYS=%s\n' ${lib.escapeShellArg (builtins.toJSON cfg.passkeys)} >> "$ENV_FILE"
> +    ''}
> +
> +    # Private key (v2.0+) - direct configuration
> +    ${lib.optionalString (cfg.auth.privateKey != "") ''
> +      echo 'PERIPHERY_PRIVATE_KEY=${cfg.auth.privateKey}' >> "$ENV_FILE"

The environment variable assignment uses single quotes which is correct, but there's a potential shell expansion issue. The `${cfg.auth.privateKey}` inside the single-quoted string will still be expanded by Nix, not by the shell. However, if `cfg.auth.privateKey` contains special characters or dollar signs, they could be interpreted when the environment file is loaded.

A safer approach would be to use `printf '%s\n' "PERIPHERY_PRIVATE_KEY=..."` or ensure proper escaping of the value, similar to how passkeys are handled on line 135 with `lib.escapeShellArg`.
```suggestion
      printf 'PERIPHERY_PRIVATE_KEY=%s\n' ${lib.escapeShellArg cfg.auth.privateKey} >> "$ENV_FILE"
```
