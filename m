From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Fri, 22 Aug 2025 14:52:35 +0000
Message-ID: <435341.c3214660048@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3214660048
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually can't reproduce the problem the way I was expecting to.  I tried downloading the dotnet runtime (both 9.0.5 and 9.0.8) binaries from microsoft, and running a FHS shell:

```
nix run --impure --expr 'with import ./. {}; buildFHSEnv { name = "env"; targetPkgs = pkgs: with pkgs; [ icu openssl ]; }'
```

and in that shell I tried running `roslyn-ls` with `DOTNET_ROOT` set to the binary runtime.  It works fine, and it finds openssl in /lib:

```
2346717 openat(AT_FDCWD, "/lib/libssl.so.3", O_RDONLY|O_CLOEXEC) = 115
```

Could you maybe try running it under `strace -f` and sharing the output?
