From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-bin: fix eval on unsupported systems
Date: Thu, 20 Aug 2026 17:12:14 +0000
Message-ID: <554603.rc3823739358@nixpkgs.nixlore.dev>
In-Reply-To: <554603.patch.e0ad45d45a15@nixpkgs.nixlore.dev>
References: <554603@nixpkgs.nixlore.dev> <554603.patch.e0ad45d45a15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554603#discussion_r3823739358
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
> @@ -56,7 +56,7 @@ let
>        else
>          "${name-prefix}-${sourcePerArch.packageType}-bin";
>  
> -    version = sourcePerArch.${cpuName}.version or (throw "unsupported CPU ${cpuName}");
> +    version = (sourcePerArch.${cpuName} or sourcePerArch.x86_64).version;

Does this work?

```suggestion
    version = sourcePerArch.${cpuName}.version or "unsupported";
```
