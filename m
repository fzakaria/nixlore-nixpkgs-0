From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lix: support experimental RPC
Date: Thu, 22 Oct 2026 21:27:26 +0000
Message-ID: <575698.rc4353715313@nixpkgs.nixlore.dev>
In-Reply-To: <575698.rc4349351185@nixpkgs.nixlore.dev>
References: <575698@nixpkgs.nixlore.dev> <575698.rc4349351185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575698#discussion_r4353715313
X-GitHub-Login: Ma27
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

Fixed.
