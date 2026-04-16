From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:23:23 +0000
Message-ID: <482922.rc3096942439@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096942439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -253,14 +653,57 @@ in
> [...]
> +        message = "services.komodo-periphery: Cannot use both auth.corePublicKeys (v2) and passkeys (v1 legacy) authentication simultaneously.";
> +      }
> +      {
> +        assertion = !(cfg.passkeyFiles != null && cfg.passkeys != [ ]);
> +        message = "services.komodo-periphery: Cannot use both passkeyFiles and passkeys. Use passkeyFiles for better security.";
> +      }
> +      {
> +        assertion = !(cfg.outbound.onboardingKeyFile != null && cfg.outbound.onboardingKey != "");

as above
