From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memos: 0.25.3 -> 0.26.2
Date: Sun, 19 Apr 2026 10:54:30 +0000
Message-ID: <510707.rc3106708263@nixpkgs.nixlore.dev>
In-Reply-To: <510707.patch.0b3263cec41d@nixpkgs.nixlore.dev>
References: <510707@nixpkgs.nixlore.dev> <510707.patch.0b3263cec41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510707#discussion_r3106708263
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -1,198 +1,182 @@
> [...]
> +        inherit (cfg) group;
>          isSystemUser = true;
> -        group = cfg.group;
>        };
>      };
>  
>      users.groups = lib.mkIf (cfg.group == "memos") {
> -      ${cfg.group} = { };

Might be a good idea to remove the mkIf for both the user and group to allow other users or groups to be set instead of the default `memos` one
