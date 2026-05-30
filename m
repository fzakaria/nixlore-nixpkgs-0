From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: Fix the config file check phase regex for create/createolddir
Date: Sat, 30 May 2026 12:41:23 +0000
Message-ID: <525600.rc3328750316@nixpkgs.nixlore.dev>
In-Reply-To: <525600.rc3325461961@nixpkgs.nixlore.dev>
References: <525600@nixpkgs.nixlore.dev> <525600.rc3325461961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525600#discussion_r3328750316
X-GitHub-Login: talyz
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

Not sure what you mean - this only adds new test cases, it shouldn't remove any existing ones.

All options for both directives are optional, but this isn't super clear from the man page tbh.
