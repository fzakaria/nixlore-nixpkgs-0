From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Wed, 08 Apr 2026 17:55:12 +0000
Message-ID: <485812.rc3053196751@nixpkgs.nixlore.dev>
In-Reply-To: <485812.rc3052970531@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev> <485812.rc3052970531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#discussion_r3053196751
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -76,25 +90,35 @@ jdk.overrideAttrs (oldAttrs: rec {
> [...]
>            # intentionally omit flag
>            ;;
> +        --with-vendor-version-string=*)
> +          # Replace the flag from the JDK to include that it is JBR and the package version, so it passes the installation tests
> +          realConfigureFlags+=('--with-vendor-version-string="nix/JBR-${version}${lib.optionalString withJcef "-jcef"}"')
> +          ;;
>          *)
>            realConfigureFlags+=("$configureFlag")

I've had a few issues with that part. I attempted quoting before, but it failed, altho I could have done something wrong. And, also, for some reason, the JBR output had a + separator, unlike the - used in the tags and versions. I can't remember if it also had a number after the +, but an example of a version that `java --version` JBR gives is `25.0.1+8-b285.56`, which was an output I got while checking the version bundled with IDEA a while back.
