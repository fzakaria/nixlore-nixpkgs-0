From: "vypxl" <vypxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.rhash
Date: Wed, 16 Jul 2025 16:14:07 +0000
Message-ID: <425802.c3079323644@nixpkgs.nixlore.dev>
In-Reply-To: <425802@nixpkgs.nixlore.dev>
References: <425802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425802#issuecomment-3079323644
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewrk 

I investigated a bit more, it looks like the build is actually perfectly fine.
It just creates the link from `.so` to the `.dll`, which does not make any sense on windows.

I believe this could be fixed by adding a simple `&& !stdenv.hostPlatform.isWindows` here in the `package.nix`:

```nix
installTargets =
    [
      "install"
      "install-lib-headers"
    ]
    ++ lib.optionals (!enableStatic && !stdenv.hostPlatform.isWindows) [
      "install-lib-so-link"
    ];
```

I will test if it works and then maybe create a PR.
