From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Partially fix cross compilation for Zig
Date: Fri, 14 Nov 2025 18:47:01 +0000
Message-ID: <438621.rc2528565984@nixpkgs.nixlore.dev>
In-Reply-To: <438621.patch.e7817d7ccf5c@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev> <438621.patch.e7817d7ccf5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621#discussion_r2528565984
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -370,6 +370,22 @@ let
>          # Handle Android SDK and NDK versions.
>          androidSdkVersion = args.androidSdkVersion or null;
>          androidNdkVersion = args.androidNdkVersion or null;
> +
> +        zigTarget =
> +          let
> +            cpu = final.parsed.cpu.name;

btw, zig use different name for i686-linux and armv7l-linux, 

I'm using something like:
```
    if stdenv.targetPlatform.isLinux && stdenv.targetPlatform.is32bit then
      "-Dtarget=${stdenv.targetPlatform.parsed.cpu.family}-linux-${stdenv.targetPlatform.parsed.abi.name}"
    else if stdenv.targetPlatform.isLinux then
      "-Dtarget=${stdenv.targetPlatform.parsed.cpu.name}-linux-${stdenv.targetPlatform.parsed.abi.name}"
     else
```
