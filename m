From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Tue, 14 Apr 2026 17:58:28 +0000
Message-ID: <509216.rc3081433436@nixpkgs.nixlore.dev>
In-Reply-To: <509216.patch.75ec8afea2e1@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev> <509216.patch.75ec8afea2e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#discussion_r3081433436
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
> @@ -48,36 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildFlags = [ "texpresso" ];
>  
> -  env.NIX_CFLAGS_COMPILE = toString (
> -    lib.optionals stdenv.hostPlatform.isDarwin [
> -      "-Wno-error=implicit-function-declaration"
> -    ]
> -  );
> -

I think these are necessary, otherwise the darwin build of texpresso fails with:
```console
texpresso> cc -O2 -ggdb -I. -fPIC -I/include -c -o ../../build/frontend/driver.o -I../dvi/ -I../include driver.c
texpresso> driver.c:92:7: error: call to undeclared function '_NSGetExecutablePath'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
texpresso>    92 |   if (_NSGetExecutablePath(exe_path, &size) != 0)
texpresso>       |       ^
texpresso> 1 error generated.
```
See e.g. https://github.com/bryango/nixpkgs-review-gha/actions/runs/24410591294 (I can also reproduce locally). With these lines restored the build succeeds.
