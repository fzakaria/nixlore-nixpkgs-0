From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zbar
Date: Wed, 05 Nov 2025 19:25:47 +0000
Message-ID: <456461.c3492948730@nixpkgs.nixlore.dev>
In-Reply-To: <456461@nixpkgs.nixlore.dev>
References: <456461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456461#issuecomment-3492948730
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional info:
It compiles when changing `doCheck = false` and runs, but when trying any examples it causes a segfault:
```
result/bin/zbarimg
ERROR: specify image file(s) to scan

usage: zbarimg [options] <image>...

scan and decode bar codes from one or more image files

options:
    -h, --help      display this help text
    --version       display version information and exit
    --polygon       output points delimiting code zone with decoded symbol data
    -q, --quiet     minimal output, only print decoded symbol data
    -v, --verbose   increase debug output level
    --verbose=N     set specific debug output level
    -d, --display   enable display of following images to the screen
    -D, --nodisplay disable display of following images (default)
    --xml, --noxml  enable/disable XML output format
    --raw           output decoded symbol data without converting charsets
    -1, --oneshot   exit after scanning one bar code
    -S<CONFIG>[=<VALUE>], --set <CONFIG>[=<VALUE>]
                    set decoder/scanner <CONFIG> to <VALUE> (or 1)

 ../nixpkgs/result/bin/zbarimg examples/ean-13.png
zsh: segmentation fault  ../nixpkgs/result/bin/zbarimg examples/ean-13.png

zbar on  master
❌139 ❯ ../nixpkgs/result/bin/zbarimg examples/ean-2.png
zsh: segmentation fault  ../nixpkgs/result/bin/zbarimg examples/ean-2.png

zbar on  master
❌139 ❯ ../nixpkgs/result/bin/zbarimg examples/ean-5.png
zsh: segmentation fault  ../nixpkgs/result/bin/zbarimg examples/ean-5.png
```
maybe some more experts from @NixOS/darwin-maintainers have some ideas?
