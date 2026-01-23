From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:10 +0000
Message-ID: <482922.rc2719660348@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660348
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -10,103 +10,228 @@ let
> [...]
> +    ''}
> +
> +    # Onboarding key (v2.0+)
> +    ${lib.optionalString (cfg.outbound.onboardingKeyFile != null) ''
> +      echo "PERIPHERY_ONBOARDING_KEY_FILE=${cfg.outbound.onboardingKeyFile}" >> "$ENV_FILE"
> +    ''}
> +    ${lib.optionalString (cfg.outbound.onboardingKey != "") ''
> +      echo 'PERIPHERY_ONBOARDING_KEY=${cfg.outbound.onboardingKey}' >> "$ENV_FILE"

Same escaping concern as the privateKey and corePublicKeys. The onboardingKey value should be properly escaped to prevent shell interpretation of special characters.
```suggestion
      printf 'PERIPHERY_ONBOARDING_KEY=%s\n' ${lib.escapeShellArg cfg.outbound.onboardingKey} >> "$ENV_FILE"
```
