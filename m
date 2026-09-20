From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Sun, 20 Sep 2026 15:51:48 +0000
Message-ID: <556193.rc4057346410@nixpkgs.nixlore.dev>
In-Reply-To: <556193@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4057346410
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  metal-toolchain =
> +    self."${attrNameOf (
> +      if (stdenvNoCC.targetPlatform ? metalToolchainVer) then
> +        stdenvNoCC.targetPlatform.metalToolchainVer
> +      else
> +        "32023.883"
> +    )}";

I changed the version, the metal toolchain has its own, independent of XCode, looking it up I have seen users using the same version but with different XCode releases 

```console
$ "$(NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link --print-out-paths .#darwin.metal-toolchain)"/bin/metal --version
Apple metal version 32023.883 (metalfe-32023.883)
Target: air64-apple-darwin25.6.0
Thread model: posix
InstalledDir: /nix/store/5cxzn8bnfq3n6vnz0hh2hh5davm29384-Metal.xctoolchain/usr/metal/current/bin
```
