From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: Fix the config file check phase regex for create/createolddir
Date: Fri, 29 May 2026 15:53:16 +0000
Message-ID: <525600.rc3325461961@nixpkgs.nixlore.dev>
In-Reply-To: <525600.patch.dfe85974ca37@nixpkgs.nixlore.dev>
References: <525600@nixpkgs.nixlore.dev> <525600.patch.dfe85974ca37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525600#discussion_r3325461961
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/logrotate.nix b/nixos/tests/logrotate.nix
> @@ -66,8 +66,10 @@ in
>              checkConf = {
>                su = "root utmp";
>                createolddir = "0750 root utmp";
> +              "createolddir " = "0750";
>                create = "root utmp";
>                "create " = "0750 root utmp";
> +              "create  " = "0750";

Let's keep one of these two with user/group to test both patterns

BTW, create user/group doesn't seem optional (createolddir is, I hadn't noticed), so might as well make it the one
