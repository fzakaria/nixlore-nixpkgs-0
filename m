From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 16 Aug 2026 15:41:01 +0000
Message-ID: <548367.rc3792127207@nixpkgs.nixlore.dev>
In-Reply-To: <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev> <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#discussion_r3792127207
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -4,41 +4,158 @@
> [...]
> +  credentialVars = [
> +    "LIVEKIT_KEY_FILE"
> +    "LIVEKIT_KEY_FROM_FILE"
> +    "LIVEKIT_SECRET_FROM_FILE"
> +  ];
> +
> +  # Returns the credentialVars that have actually been set
> +  activeCredentialVars = lib.filter (name: cfg.environment.${name} != null) credentialVars;

I'm not certain about this approach... seems like it would need updating when lk-jwt-service changes. Maybe it can be done for all variables ending in `_FILE`? Or maybe we should just have the user configure `CredentialFile` themselves... The current approach you made might be okay also, but I'm not sure.

I'll let others give feedback for this.
