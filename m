From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: skip tests on incompatible kernel versions
Date: Sat, 13 Sep 2025 00:27:14 +0000
Message-ID: <442489.rc2345656189@nixpkgs.nixlore.dev>
In-Reply-To: <442489.patch.408f5f946123@nixpkgs.nixlore.dev>
References: <442489@nixpkgs.nixlore.dev> <442489.patch.408f5f946123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442489#discussion_r2345656189
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -175,6 +175,46 @@ buildGoModule (finalAttrs: {
>      in
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
> +  # copied from pkgs/build-support/go/module.nix, with modification
> +  checkPhase = ''

```suggestion
  ${if stdenv.buildPlatform.isLinux then "checkPhase" else null} = ''
```

This makes the build on Darwin and cross work correctly, I think.
