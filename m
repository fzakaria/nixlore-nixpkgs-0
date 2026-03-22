From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins-slave: Pin Java version to 25
Date: Sun, 22 Mar 2026 13:34:13 +0000
Message-ID: <501724.rc2971533349@nixpkgs.nixlore.dev>
In-Reply-To: <501724.rc2969715683@nixpkgs.nixlore.dev>
References: <501724@nixpkgs.nixlore.dev> <501724.rc2969715683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501724#discussion_r2971533349
X-GitHub-Login: felixsinger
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

The documentation should **not** suggest to use the JDK package for the same reason I've mentioned in the commit message. I also think it's a pretty bad idea to make the documentation say something different than what's actually used.

Java 25 is the latest supported release and this pull request just follows PR #412480 and #491796. The slave component was just forgotten.

A full list of supported Java versions is here https://www.jenkins.io/doc/book/platform-information/support-policy-java/
