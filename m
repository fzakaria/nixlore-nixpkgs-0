From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsync: add ssh to $PATH
Date: Sat, 25 Jul 2026 20:00:21 +0000
Message-ID: <540051.rc3650922433@nixpkgs.nixlore.dev>
In-Reply-To: <540051.patch.369b307ab6a8@nixpkgs.nixlore.dev>
References: <540051@nixpkgs.nixlore.dev> <540051.patch.369b307ab6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540051#discussion_r3650922433
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rsync.nix b/nixos/modules/services/misc/rsync.nix
> @@ -137,6 +137,7 @@ in
>  
>            services.${systemdName} = {
>              inherit description;
> +            path = [ config.programs.ssh.package ];

Generally in favor of this change, but there is one use case where one might use rsync without ssh, namely syncing RPKI repositories.
But on the other hand, these machines, like almost all machines, have OpenSSH installed anyways, so I am fine with it.

LGTM, but wanted to drop my 2cts. 🙂
