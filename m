From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 18 Oct 2026 09:55:57 +0000
Message-ID: <548367.rc4306583803@nixpkgs.nixlore.dev>
In-Reply-To: <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev> <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#discussion_r4306583803
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -4,41 +4,158 @@
> [...]
>    cfg = config.services.lk-jwt-service;
> +
> +  # Environment variables that point to a file and should be routed through systemd's LoadCredential= mechanism.
> +  credentialVars = [
> +    "LIVEKIT_KEY_FILE"
> +    "LIVEKIT_KEY_FROM_FILE"
> +    "LIVEKIT_SECRET_FROM_FILE"
> +  ];

This risks de-syncing with upstream, a separate option that always goes through systemd credentials may be a better idea.
