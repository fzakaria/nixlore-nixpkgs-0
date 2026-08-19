From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build with `pkgsLLVM`
Date: Wed, 19 Aug 2026 23:39:44 +0000
Message-ID: <552872.rc3817544816@nixpkgs.nixlore.dev>
In-Reply-To: <552872.patch.cc08ef335f32@nixpkgs.nixlore.dev>
References: <552872@nixpkgs.nixlore.dev> <552872.patch.cc08ef335f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552872#discussion_r3817544816
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -17,7 +17,9 @@
>    wrapBintoolsWith,
>    ...
>  }@args:
> -
> +let
> +  useLLVM = stdenv.targetPlatform.useLLVM or false;

```suggestion
  inherit (stdenv.hostPlatform) useLLVM;
```

`or false` came from the days `useLLVM` wasn't always in the platform. I think the host platform is the one to pull it from.
