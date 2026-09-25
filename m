From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/{cron,fcron}: init
Date: Fri, 25 Sep 2026 16:07:16 +0000
Message-ID: <563183.rc4106367048@nixpkgs.nixlore.dev>
In-Reply-To: <563183.patch.5d9a2d61b3ea@nixpkgs.nixlore.dev>
References: <563183@nixpkgs.nixlore.dev> <563183.patch.5d9a2d61b3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563183#discussion_r4106367048
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcron/package.nix b/pkgs/by-name/fc/fcron/package.nix
> @@ -66,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
>      find -type f | xargs sed -i -e 's@^\(\s\)*chown@\1:@' -e 's@^\(\s\)*chgrp@\1:@'
>    '';
>  
> +  passthru.tests.nixos = nixosTests.fcron;

nit

```suggestion
  passthru.tests = {
    inherit (nixosTests) fcron;
  };
```
