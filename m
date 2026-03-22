From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins-slave: Pin Java version to 25
Date: Sun, 22 Mar 2026 18:27:20 +0000
Message-ID: <501724.rc2971883402@nixpkgs.nixlore.dev>
In-Reply-To: <501724.rc2969715683@nixpkgs.nixlore.dev>
References: <501724@nixpkgs.nixlore.dev> <501724.rc2969715683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501724#discussion_r2971883402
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

My point is that per that chart JDKs 17, 21, and 25 are all supported. As-is, the option will render like:
```
services.jenkinsSlave.javaPackage
The jdk25 package to use.
Type: package
Default: pkgs.jdk25
Declared by: <nixpkgs/nixos/modules/services/continuous-integration/jenkins/slave.nix>
```
Because JDKs 17 and 21 are also supported, this is misleading. (I guess it would also be misleading for the other Jenkins module)

With the change I suggested, it renders like:
```
services.jenkinsSlave.javaPackage
The jdk package to use.
Type: package
Default: pkgs.jdk25
Declared by: <nixpkgs/nixos/modules/services/continuous-integration/jenkins/slave.nix>
```
Perhaps adding some extra text would help? For example:
```suggestion
      javaPackage = lib.mkPackageOption pkgs "jdk" {
        default = [ "jdk25" ];
        extraDescription = ''
          See [Jenkins' site][1] for supported versions.

          [1]: https://www.jenkins.io/doc/book/platform-information/support-policy-java/
        '';
      };
```
would render as:

<pre>`
services.jenkinsSlave.javaPackage
The jdk package to use. See Jenkins’ site <https://www.jenkins.io/doc/book/platform-information/support-policy-java/> for supported versions.
Type: package
Default: pkgs.jdk25
Declared by: &lt;nixpkgs/nixos/modules/services/continuous-integration/jenkins/slave.nix&gt;
`</pre>
