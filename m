From: "Sped0n" <Sped0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diun: init at 4.31.0
Date: Tue, 10 Feb 2026 19:13:23 +0000
Message-ID: <480935.c3880170618@nixpkgs.nixlore.dev>
In-Reply-To: <480935@nixpkgs.nixlore.dev>
References: <480935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480935#issuecomment-3880170618
X-GitHub-Login: Sped0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, forgot to disable cgo

https://github.com/crazy-max/diun/blob/76c0fe99212adc58d6a3433bbcde1ffa9fb879c4/Dockerfile#L11
```
id: ofborg-core ╱ system: x86_64-darwin ╱
Cannot nix-instantiate `diun.passthru.tests` because:
error: attribute 'tests' in selection path 'diun.passthru.tests' not found
Cannot nix-instantiate `maintainers` because:
error: attribute 'maintainers' in selection path 'maintainers' not found
Cannot nix-instantiate `maintainers.passthru.tests` because:
error: attribute 'maintainers' in selection path 'maintainers.passthru.tests' not found
these 2 derivations will be built:
  /nix/store/sf4nczkgkd3wm2cy33vb1blmj55xvfsi-source.drv
  /nix/store/zls63xqcbvgwnd1yplznp2gx3xqhbfc3-diun-4.31.0.drv
these 2 paths will be fetched (36.70 MiB download, 192.20 MiB unpacked):
  /nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5
  /nix/store/y2g8if38z0dfcwmr81p9pbnz00l7fmrl-version-check-hook
copying path '/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5' from 'https://cache.nixos.org'...
copying path '/nix/store/y2g8if38z0dfcwmr81p9pbnz00l7fmrl-version-check-hook' from 'https://cache.nixos.org'...
building '/nix/store/sf4nczkgkd3wm2cy33vb1blmj55xvfsi-source.drv'...
structuredAttrs is enabled
trying https://github.com/crazy-max/diun/archive/v4.31.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 11954k   0 11954k   0     0  2562k     0  --:--:--  0:00:04 --:--:--  3545k
unpacking source archive /private/tmp/nix-build-source.drv-0/download.tar.gz
building '/nix/store/zls63xqcbvgwnd1yplznp2gx3xqhbfc3-diun-4.31.0.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/v1y6q5s22f33bzswaxdg33cxdld63bkp-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd
# runtime/cgo
dyld[75156]: Symbol not found: __ZNSt3__122__libcpp_verbose_abortEPKcz
  Referenced from: <43FB60F8-8339-3650-B268-C4AA2159DF13> /nix/store/hrsbsk9kh47n72vwcqvl1lgm0skblvjq-clang-21.1.8-lib/lib/libclang-cpp.dylib (built for macOS 14.0 which is newer than running OS)
  Expected in:     <5C425EA0-066D-38B9-9DB4-8D3885D78B6B> /usr/lib/libc++.1.dylib
/nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang: line 277: 75156 Abort trap: 6              /nix/store/hsvpvdk0a4anrblgahnsphylz40l5djh-clang-21.1.8/bin/clang "@$responseFile"
error: builder for '/nix/store/zls63xqcbvgwnd1yplznp2gx3xqhbfc3-diun-4.31.0.drv' failed with exit code 1;
       last 13 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/v1y6q5s22f33bzswaxdg33cxdld63bkp-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd
       > # runtime/cgo
       > dyld[75156]: Symbol not found: __ZNSt3__122__libcpp_verbose_abortEPKcz
       >   Referenced from: <43FB60F8-8339-3650-B268-C4AA2159DF13> /nix/store/hrsbsk9kh47n72vwcqvl1lgm0skblvjq-clang-21.1.8-lib/lib/libclang-cpp.dylib (built for macOS 14.0 which is newer than running OS)
       >   Expected in:     <5C425EA0-066D-38B9-9DB4-8D3885D78B6B> /usr/lib/libc++.1.dylib
       > /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang: line 277: 75156 Abort trap: 6              /nix/store/hsvpvdk0a4anrblgahnsphylz40l5djh-clang-21.1.8/bin/clang "@$responseFile"
       For full logs, run 'nix log /nix/store/zls63xqcbvgwnd1yplznp2gx3xqhbfc3-diun-4.31.0.drv'.
```
