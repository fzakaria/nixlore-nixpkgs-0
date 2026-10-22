From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lix: support experimental RPC
Date: Thu, 22 Oct 2026 14:09:48 +0000
Message-ID: <575698.rc4349351185@nixpkgs.nixlore.dev>
In-Reply-To: <575698.patch.e73ab0e9a1c6@nixpkgs.nixlore.dev>
References: <575698@nixpkgs.nixlore.dev> <575698.patch.e73ab0e9a1c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575698#discussion_r4349351185
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
> @@ -101,6 +110,19 @@ in
> [...]
> +      cfg.envVars
> +      // lib.optionalAttrs enableExperimentalRpc {
> +        NIX_REMOTE = "daemon?protocol=any";
> +      };
> +
> +    systemd.sockets."lix-daemon-xp1".wantedBy = lib.mkIf enableExperimentalRpc [ "sockets.target" ];
> +
> +    systemd.services."lix-daemon-xp1@" = lib.mkIf enableExperimentalRpc {

that's not called for here. we already have `commonDaemonConfig` for most of this, and the nix-daemon settings [here](https://github.com/Ma27/nixpkgs/blob/3a91c3650c12a1dbab726a104dc701bf36573b70/nixos/modules/programs/lix.nix#L71) could be let-bound and reused.
