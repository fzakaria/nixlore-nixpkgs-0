From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
Date: Sun, 23 Aug 2026 11:34:24 +0000
Message-ID: <554929.c5385779175@nixpkgs.nixlore.dev>
In-Reply-To: <554929@nixpkgs.nixlore.dev>
References: <554929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554929#issuecomment-5385779175
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> '/nix/store/bkmr8mcd6hs4z76089z2r9cgxcnj148r-linux-6.6.152-dev/lib/modules/6.6.152/build/conftest.sh': No such file or directory

Now its trying to execute conftest in the kernel source, why is `pwd`there...

Locally the logs are: 
```console
NVIDIA: calling KBUILD...
make[1]: Entering directory '/nix/store/r4z3nvwwwbg9x9lxddbdjbkbpi5sgnin-linux-6.18.44-dev/lib/modules/6.18.44/source'
make  -C /build/nvidia-x11-340.108-modsrc \
-f /nix/store/r4z3nvwwwbg9x9lxddbdjbkbpi5sgnin-linux-6.18.44-dev/lib/modules/6.18.44/source/Makefile modules
make[2]: Entering directory '/build/nvidia-x11-340.108-modsrc'
```

So the `src` fix works for KBuild 6.18, but not 6.6
