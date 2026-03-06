From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/journald: migrate to rfc42-style config
Date: Fri, 06 Mar 2026 04:59:37 +0000
Message-ID: <455499.rc2893826676@nixpkgs.nixlore.dev>
In-Reply-To: <455499.patch.93111d719625@nixpkgs.nixlore.dev>
References: <455499@nixpkgs.nixlore.dev> <455499.patch.93111d719625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455499#discussion_r2893826676
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -14,87 +13,71 @@ in
>        [ "services" "journald" "enableHttpGateway" ]
>        [ "services" "journald" "gateway" "enable" ]
>      )
> +    (lib.mkRenamedOptionModule
> +      [ "services" "journald" "rateLimitInterval" ]
> +      [ "services" "journald" "settings" "Journal" "RateLimitInterval" ]

`RateLimitInterval` was renamed to `RateLimitIntervalSec` in https://github.com/systemd/systemd/commit/f0367da7d1a61ad698a55d17b5c28ddce0dc265a. The old name still works for compat, but since you're touching all this anyway, might as well use the current name.
