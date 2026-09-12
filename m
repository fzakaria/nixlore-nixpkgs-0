From: "Sittymin" <Sittymin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Sat, 12 Sep 2026 08:46:40 +0000
Message-ID: <541907.c5644826855@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5644826855
X-GitHub-Login: Sittymin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build works for me when using the default `stdenv` and only treating `intel-llvm` as the SYCL kernel compiler. Here’s the relevant config snippet from my [NUR repo](https://github.com/Sittymin/NUR/blob/ac3485a272f00dcf96fb5728b6f9e290d82108f3/pkgs/blender/default.nix#L24-L26):

```nix
(pkgs.lib.cmakeFeature "SYCL_ROOT_DIR" "${pkgs.intel-llvm}")
(pkgs.lib.cmakeFeature "LEVEL_ZERO_ROOT_DIR" "${pkgs.level-zero}")
(pkgs.lib.cmakeBool "WITH_CYCLES_ONEAPI_BINARIES" true)
```

You could try this approach.
