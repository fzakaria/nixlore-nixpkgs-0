From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/{cron,fcron}: init
Date: Fri, 25 Sep 2026 16:07:42 +0000
Message-ID: <563183.rc4106370614@nixpkgs.nixlore.dev>
In-Reply-To: <563183.patch.93b03b59e116@nixpkgs.nixlore.dev>
References: <563183@nixpkgs.nixlore.dev> <563183.patch.93b03b59e116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563183#discussion_r4106370614
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isc-cron/package.nix b/pkgs/by-name/is/isc-cron/package.nix
> @@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/{{,s}bin,share/man/man{1,5,8}}
>    '';
>  
> +  passthru.tests.nixos = nixosTests.cron;

nit

```suggestion
  passthru.tests = {
    inherit (nixosTests) cron;
  };
```
