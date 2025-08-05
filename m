From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 23:05:29 +0000
Message-ID: <430490.rc2255506423@nixpkgs.nixlore.dev>
In-Reply-To: <430490.patch.487e725463eb@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.patch.487e725463eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2255506423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,182 @@
> [...]
> +
> +    systemd.service = {
> +      after = [ "network.target" ];
> +      documentation = [ "man:php-fpm(8)" ];
> +
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";

```suggestion
        ExecReload = toString [
          (lib.getExe' pkgs.coreutils "kill")
          "-USR2"
          "$MAINPID"
        ];
```
<del>Sorry, I have a commandline tokenization kink.
