From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: makeScope -> makeScopeWithSplicing
Date: Thu, 16 Oct 2025 12:26:01 +0000
Message-ID: <447492.rc2435721890@nixpkgs.nixlore.dev>
In-Reply-To: <447492.patch.1cfbe94e3896@nixpkgs.nixlore.dev>
References: <447492@nixpkgs.nixlore.dev> <447492.patch.1cfbe94e3896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447492#discussion_r2435721890
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -2,50 +2,56 @@
> [...]
> +      };
> +
> +      # FIXME untested with llvmPackages_16 was using llvmPackages_8
> +      crossThreadsStdenv = pkgs.overrideCC pkgs.stdenvNoLibc (
> +        if pkgs.buildPackages.stdenv.hostPlatform.useLLVM or false then
> +          pkgs.buildPackages.llvmPackages.clangNoLibcxx
> +        else
> +          pkgs.buildPackages.gccWithoutTargetLibc.override (old: {

```
nix-repl> pkgsCross.x86_64-windows.windows
{
  callPackage = { ... };
  crossThreadsStdenv = «error: boolean 'true' is not equal to boolean 'false'»;
  dlfcn = «derivation /nix/store/0sk06fpfrkvdzz7gf92z4mf7g8vrrvib-dlfcn-x86_64-pc-windows-msvc-1.3.1.drv»;
  libgnurx = «derivation /nix/store/lj0mx9vx0wmsfkdb3yh53751vxibyp00-libgnurx-x86_64-pc-windows-msvc-2.5.1.drv»;
  mcfgthreads = «error: boolean 'true' is not equal to boolean 'false'»;
  mingw_w64 = «derivation /nix/store/4k9lv98m2z6zh59a3r062ygjdlfh9va6-mingw-w64-x86_64-pc-windows-msvc-13.0.0.drv»;
  mingw_w64_headers = «derivation /nix/store/nbhx1dzl7fv4rhb8d7qfsqd56nim06xd-mingw_w64-headers-13.0.0.drv»;
evaluation warning: windows.mingw_w64_pthreads is deprecated, windows.pthreads should be preferred
«error: boolean 'true' is not equal to boolean 'false'»;
  newScope = { ... };
  npiperelay = «derivation /nix/store/8vrpgza110nbf560hka13fncrciabqwd-npiperelay-x86_64-pc-windows-msvc-0.1.0.drv»;
  overrideScope = { ... };
  packages = { ... };
  pthreads = «error: boolean 'true' is not equal to boolean 'false'»;
  recurseForDerivations = true;
  sdk = «derivation /nix/store/dyyamalzb45rs7icl61qa02mlbvca3n5-msvc-sdk-17.14.36414.22.drv»;
}
```

`error: boolean 'true' is not equal to boolean 'false'`
