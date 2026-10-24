From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lix: support experimental RPC
Date: Sat, 24 Oct 2026 14:08:36 +0000
Message-ID: <575698.rc4367367474@nixpkgs.nixlore.dev>
In-Reply-To: <575698.patch.e73ab0e9a1c6@nixpkgs.nixlore.dev>
References: <575698@nixpkgs.nixlore.dev> <575698.patch.e73ab0e9a1c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575698#discussion_r4367367474
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
> @@ -101,6 +110,22 @@ in
> [...]
> +      cfg.envVars
> +      // lib.optionalAttrs enableExperimentalRpc {
> +        NIX_REMOTE = "daemon?protocol=any";
> +      };
> +
> +    systemd.sockets."lix-daemon-xp1".wantedBy = lib.mkIf enableExperimentalRpc [ "sockets.target" ];
> +
> +    systemd.services."lix-daemon-xp1@" = lib.mkIf enableExperimentalRpc (

This creates an empty unit when `enableExperimentalRpc` is false:
```
systemd[1]: lix-daemon-xp1.socket: Unit has no Listen setting (ListenStream=, ListenDatagram=, ListenFIFO=, ...). Refusing.
```
