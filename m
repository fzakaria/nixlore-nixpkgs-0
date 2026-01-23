From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:11 +0000
Message-ID: <482922.rc2719660372@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660372
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -253,14 +631,57 @@ in
> [...]
> +        assertion = !(cfg.passkeyFiles != null && cfg.passkeys != [ ]);
> +        message = "services.komodo-periphery: Cannot use both passkeyFiles and passkeys. Use passkeyFiles for better security.";
> +      }
> +      {
> +        assertion = !(cfg.outbound.onboardingKeyFile != null && cfg.outbound.onboardingKey != "");
> +        message = "services.komodo-periphery: Cannot use both outbound.onboardingKeyFile and outbound.onboardingKey. Use outbound.onboardingKeyFile for better security.";
> +      }
> +    ];

The assertions check for conflicts between `passkeys` and `auth.corePublicKeys` (line 662), and between `passkeys` and `passkeyFiles` (line 666), but there's no check for conflicts between `passkeyFiles` and `auth.corePublicKeys`. This could allow users to accidentally configure both v1 and v2 authentication mechanisms simultaneously via passkeyFiles.

Add an assertion to check: `!(cfg.auth.corePublicKeys != [ ] && cfg.passkeyFiles != null)`
