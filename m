From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] cups: 2.4.15 -> 2.4.16
Date: Sat, 03 Jan 2026 07:44:38 +0000
Message-ID: <468820.c3706868379@nixpkgs.nixlore.dev>
In-Reply-To: <468820@nixpkgs.nixlore.dev>
References: <468820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468820#issuecomment-3706868379
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, I have been unable to get this to build a full system, 
the only change to my previous system is this overlay 
```
(final: prev: {
                  cups = prev.cups.overrideAttrs (old: {
                    version = "2.4.16";
                    src = pkgs.fetchurl {
                      url = "https://github.com/OpenPrinting/cups/releases/download/v2.4.16/cups-2.4.16-source.tar.gz";
                      hash = "sha256-AzlYcgS0+UKN0FkuswHewL+epuqNzl2WkNVr5YWrqS0=";
                    };
                  });
                })
```

the build fails on a different packge 
```
/nix/store/5i8blsghyxmjpfwmmqcii0dfillgjbf1-qtbase-6.10.1/lib/libQt6Network.so.6.10.1  /nix/store/5i8blsghyxmjpfwmmqcii0dfillgjbf1-qtbase-6.10.1/lib/libQt6Core.so.6.10.1 && :
       > sh: /build/qtwebengine-everywhere-src-6.10.1/build/linker_ulimit.sh: /bin/bash: bad interpreter: No such file or directory
       > ninja: build stopped: subcommand failed.      t    2       ❯ l  /
       For full logs, run:
```
