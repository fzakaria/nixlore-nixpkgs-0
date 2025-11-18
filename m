From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/send: Add `environmentFile` option for securely passing secrets
Date: Tue, 18 Nov 2025 21:00:05 +0000
Message-ID: <462978.rc2539678385@nixpkgs.nixlore.dev>
In-Reply-To: <462978.patch.3a337a0a5264@nixpkgs.nixlore.dev>
References: <462978@nixpkgs.nixlore.dev> <462978.patch.3a337a0a5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462978#discussion_r2539678385
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/send.nix b/nixos/modules/services/web-servers/send.nix
> @@ -159,6 +175,7 @@ in
>          LoadCredential = lib.optionalString (
>            cfg.redis.passwordFile != null
>          ) "redis-password:${cfg.redis.passwordFile}";

This isn't from this PR, but this snippet should be changed to string concatenation rather than interpolation. If redis.password is a path type (raw path type, not a string), then interpolation will force a store copy, making credentials world-readable.
