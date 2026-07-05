From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Sun, 05 Jul 2026 10:26:30 +0000
Message-ID: <537184.rc3524693301@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3502054777@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3502054777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3524693301
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4409,12 +4409,13 @@ with pkgs;
>      jre = jre8;
>    };
>  
> -  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cling { })
> +  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cpp { })
>      cpp11-kernel
>      cpp14-kernel

I'm a little conflicted about which kernels to include, especially given that these are currently exported at the top level in `all-packages.nix`.

If we look at it as a matrix of version 11/14/17/20/23 and languages C/C++, that's 5x2 = 10 kernels. Adding OpenMP/non-OpenMP for each would potentially blow up the matrix to 20 kernels.

Yet some of the kernels have limitations, like the one you mentioned about widgets in c++11 and c++14.

Given that these kernelspecs are cheap to build (just short text files), I'm considering something more like the following: we expose *two* kernels, called `c-kernel` and `cpp-kernel`, which both default to a reasonable version. And they would both have overridable options, so you could do something (for either of them) like 

```
cpp-kernel.override {
  std = "c++17";
  openmp = true;
}
```

This way the default is a known-reasonable version, and users who know what they're doing can try their own combinations. What do you think?

If you want to include the `openmp` flag, I'll probably need some help figuring out how to turn it on / test it.
