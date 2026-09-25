From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unciv: update to 4.22.11 and add Darwin app bundle support
Date: Fri, 25 Sep 2026 23:07:11 +0000
Message-ID: <521745.rc4109288070@nixpkgs.nixlore.dev>
In-Reply-To: <521745.patch.b2c3cd665d8a@nixpkgs.nixlore.dev>
References: <521745@nixpkgs.nixlore.dev> <521745.patch.b2c3cd665d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521745#discussion_r4109288070
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
> @@ -1,81 +1,101 @@
> [...]
> +    desktopToDarwinBundle
> +    makeBinaryWrapper
>    ];
>  
> +  # Gradle needs to bind
> +  __darwinAllowLocalNetworking = true;
> +
> +  env.JAVA_HOME = jdk21;

```suggestion
  env = {
    JAVA_HOME = jdk21;
  }
  # Prefer IPv4 to fix sandboxed Darwin builds.
  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
  };
```
