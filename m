From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/send: change type of passwordFile to str
Date: Wed, 19 Nov 2025 16:20:36 +0000
Message-ID: <463212.rc2542719825@nixpkgs.nixlore.dev>
In-Reply-To: <463212.patch.cff9d2df63ae@nixpkgs.nixlore.dev>
References: <463212@nixpkgs.nixlore.dev> <463212.patch.cff9d2df63ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463212#discussion_r2542719825
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/send.nix b/nixos/modules/services/web-servers/send.nix
> @@ -112,11 +112,11 @@ in
>          };
>  
>          passwordFile = mkOption {
> -          type = types.nullOr types.path;
> +          type = types.nullOr types.str;

This is a backwards-incompatible change that also becomes a silent error when evaluation doesn't catch bad values being passed here. I think this is probably not the best way to fix the aforementioned problem.

Instead, you should replace the `LoadCredential` attribute to use string concatenation `"redis-password:" + toString cfg.redis.passwordFile`. This should avoid the implicit copy to store behaviour whilst preserving existing expectations.
