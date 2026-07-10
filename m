From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsync: add ssh to $PATH
Date: Fri, 10 Jul 2026 21:35:50 +0000
Message-ID: <540051.rc3562122420@nixpkgs.nixlore.dev>
In-Reply-To: <540051.rc3562058246@nixpkgs.nixlore.dev>
References: <540051@nixpkgs.nixlore.dev> <540051.rc3562058246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540051#discussion_r3562122420
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rsync.nix b/nixos/modules/services/misc/rsync.nix
> @@ -137,6 +137,7 @@ in
>  
>            services.${systemdName} = {
>              inherit description;
> +            path = [ pkgs.openssh ];

I went with `programs.ssh.package` instead since `services.openssh.package` is the server rather than the client.
