From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.beautils: fix build
Date: Tue, 08 Dec 2026 22:47:12 +0000
Message-ID: <599138.rc4848884091@nixpkgs.nixlore.dev>
In-Reply-To: <599138.patch.1175458100eb@nixpkgs.nixlore.dev>
References: <599138@nixpkgs.nixlore.dev> <599138.patch.1175458100eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599138#discussion_r4848884091
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2634,6 +2635,12 @@ let
>        enableParallelBuilding = false;
>      });
>  
> +    beautils = old.beautils.overrideAttrs (attrs: {
> +      env = (attrs.env or { }) // {
> +        LC_ALL = "en_US.UTF-8";

```suggestion
        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
```
