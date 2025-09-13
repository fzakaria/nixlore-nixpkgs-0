From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Set ProtectSystem to `strict`
Date: Sat, 13 Sep 2025 19:04:49 +0000
Message-ID: <442008.rc2346900695@nixpkgs.nixlore.dev>
In-Reply-To: <442008.rc2340185439@nixpkgs.nixlore.dev>
References: <442008@nixpkgs.nixlore.dev> <442008.rc2340185439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442008#discussion_r2346900695
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -349,7 +349,10 @@ in
>          ProtectKernelLogs = true;
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
> -        ProtectSystem = "full";
> +        ProtectSystem = "strict";
> +        ReadWritePaths = [
> +          cfg.stateDir
> +        ];

Good catch. I didn't see that. I'm not entirely sure about the intent of that option and why one would want to use a different directory other than `/var/log/murmur`.

No matter what, I can not see that the specified directory is created anywhere and thus it's up to the user to create it. I'm thinking about replacing it with a boolean option, say `logToFile`, and just using the SystemD option `LogsDirectory`, which creates the `/var/log/murmur` directory and also makes it writable.
