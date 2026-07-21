From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2025-05-15 -> 0-unstable-2026-07-19
Date: Tue, 21 Jul 2026 19:46:07 +0000
Message-ID: <542537.c5038350119@nixpkgs.nixlore.dev>
In-Reply-To: <542537@nixpkgs.nixlore.dev>
References: <542537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542537#issuecomment-5038350119
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails when trying to build the mumble dependency. Not quite sure yet what's going on there.

```
       > ld: warning: dylib (/nix/store/3c2m4p8mc0pzc3ksca19asazsk6b8iqp-protobuf-35.1/lib/libutf8_validity.35.1.0.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/zn3946y02ygwmxwr26ma1r229cmp5ly9-qtbase-5.15.19/lib/libQt5Xml.5.15.19.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/31gfx36jizlxkj7xcch47rg4vbcj9qmg-abseil-cpp-20260107.1/lib/libabsl_base.2601.0.0.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/zn3946y02ygwmxwr26ma1r229cmp5ly9-qtbase-5.15.19/lib/libQt5Network.5.15.19.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/1daf6qas3z0ccsx4a2j522mrm34awwb1-qtsvg-5.15.19/lib/libQt5Svg.5.15.19.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/zn3946y02ygwmxwr26ma1r229cmp5ly9-qtbase-5.15.19/lib/libQt5Concurrent.5.15.19.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/zn3946y02ygwmxwr26ma1r229cmp5ly9-qtbase-5.15.19/lib/libQt5Gui.5.15.19.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/zn3946y02ygwmxwr26ma1r229cmp5ly9-qtbase-5.15.19/lib/libQt5Sql.5.15.19.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/zn3946y02ygwmxwr26ma1r229cmp5ly9-qtbase-5.15.19/lib/libQt5Core.5.15.19.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/zn3946y02ygwmxwr26ma1r229cmp5ly9-qtbase-5.15.19/lib/libQt5Widgets.5.15.19.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/ci63ra5mc4xqq02814m4lw983jrwzcfz-xar-minimal-503-lib/lib/libxar.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/8fvxwya18w1lmlac1mhgvn6yswsawvi3-speexdsp-1.2.1/lib/libspeexdsp.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > ld: warning: dylib (/nix/store/98lhpi8lz105cyj1hhgzmps28yxyy76k-libopus-1.6.1/lib/libopus.dylib) was built for newer macOS version (14.0) than being linked (11.0)
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 14293 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > ninja: build stopped: subcommand failed.
       For full logs, run:
               nix log /nix/store/1k1xgpwvq7n8g0s1isldak149z7ip80s-mumble-1.5.901.drv
```
