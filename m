From: "joelishness" <joelishness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils-unwrapped-all-targets: fails to locate libbfd-2.46.dylib on aarch64-darwin
Date: Fri, 19 Jun 2026 02:45:23 +0000
Message-ID: <523411.c4748024409@nixpkgs.nixlore.dev>
In-Reply-To: <523411@nixpkgs.nixlore.dev>
References: <523411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523411#issuecomment-4748024409
X-GitHub-Login: joelishness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue is causing openscad to fail?

```
...
       > /nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: objects/src/GLView.o: in function `GLView::enable_opencsg_shaders()':
       > GLView.cc:(.text+0x3997): undefined reference to `__GLXEW_SGIX_pbuffer'
       > /nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: GLView.cc:(.text+0x39a7): undefined reference to `__GLXEW_SGIX_fbconfig'
       > collect2: error: ld returned 1 exit status
       > make: *** [Makefile:932: openscad] Error 1
       For full logs, run:
         nix log /nix/store/1ilc5m1rllizkya1xzpp544gcka5y4nd-openscad-2021.01.drv

```

```
❯ nix log /nix/store/1ilc5m1rllizkya1xzpp544gcka5y4nd-openscad-2021.01.drv

...
g++ -c -pipe -DSTACKSIZE=8388608 -fno-strict-aliasing -O2 -std=c++1y -I/nix/store/rjadd507fdm0mxb5gy8xbygnszg22mg8-cairo->
g++ -c -pipe -DSTACKSIZE=8388608 -fno-strict-aliasing -O2 -std=c++1y -I/nix/store/rjadd507fdm0mxb5gy8xbygnszg22mg8-cairo->
g++ -Wl,-O1 -Wl,-rpath,/nix/store/ay6xl60h9av5drb3hp8l8c442j112251-qtbase-5.15.18/lib -o openscad objects/src/AST.o objec>
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: objects/src/GLView.o: in function `GLView::enable_o>
GLView.cc:(.text+0x3997): undefined reference to `__GLXEW_SGIX_pbuffer'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: GLView.cc:(.text+0x39a7): undefined reference to `_>
collect2: error: ld returned 1 exit status
make: *** [Makefile:932: openscad] Error 1
```
