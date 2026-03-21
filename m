From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: Drop default packages from `package` option
Date: Sat, 21 Mar 2026 16:10:08 +0000
Message-ID: <501713.rc2969755560@nixpkgs.nixlore.dev>
In-Reply-To: <501713.patch.4273fc60d7f5@nixpkgs.nixlore.dev>
References: <501713@nixpkgs.nixlore.dev> <501713.patch.4273fc60d7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501713#discussion_r2969755560
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
> @@ -86,14 +86,14 @@ in
> [...]
>            pkgs.stdenv
>            pkgs.git
>            pkgs.jdk25
>            config.programs.ssh.package
>            pkgs.nix
> -        ];
> -        defaultText = lib.literalExpression "[ pkgs.stdenv pkgs.git pkgs.jdk17 config.programs.ssh.package pkgs.nix ]";
> +        '';

Shouldn't this be


```suggestion
        example = lib.literalExpression ''
          [
            pkgs.stdenv
            pkgs.git
            pkgs.jdk25
            config.programs.ssh.package
            pkgs.nix
          ]
        '';
```
?
