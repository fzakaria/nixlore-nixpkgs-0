From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins-slave: Pin Java version to 25
Date: Sat, 21 Mar 2026 15:32:30 +0000
Message-ID: <501724.rc2969715683@nixpkgs.nixlore.dev>
In-Reply-To: <501724.patch.2accaf8c1cf9@nixpkgs.nixlore.dev>
References: <501724@nixpkgs.nixlore.dev> <501724.patch.2accaf8c1cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501724#discussion_r2969715683
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/slave.nix b/nixos/modules/services/continuous-integration/jenkins/slave.nix
> @@ -54,7 +54,7 @@ in
>          '';
>        };
>  
> -      javaPackage = lib.mkPackageOption pkgs "jdk" { };
> +      javaPackage = lib.mkPackageOption pkgs "jdk25" { };

If versions other than 25 are supported, I suggest this change, because your code would make the documentation say "the jdk25 package to use", and the below code would make it say "the jdk package to use".

```suggestion
      javaPackage = lib.mkPackageOption pkgs "jdk" { default = [ "jdk25" ]; };
```
