From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris-free
Date: Sat, 25 Apr 2026 18:34:10 +0000
Message-ID: <513245.c4320293674@nixpkgs.nixlore.dev>
In-Reply-To: <513245@nixpkgs.nixlore.dev>
References: <513245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513245#issuecomment-4320293674
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To bypass the failing tests only for the affected application without rebuilding your entire system, you can intercept the buildFHSEnv function and override openldap specifically within the app's multiPkgs environment.

You can also use the overlay approach like this:
```nix
{
  nixpkgs.overlays = [
    (_: prev: {
      openldap = prev.openldap.overrideAttrs {
        doCheck = !prev.stdenv.hostPlatform.isi686;
      };
    })
  ];
}
```
It should only trigger rebuilds of packages that depend on `pkgsi686Linux.openldap`, no kde packages had to compile on my system.

Solution seen here: https://github.com/NixOS/nixpkgs/issues/426717#issuecomment-3120592896
