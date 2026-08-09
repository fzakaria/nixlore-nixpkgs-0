From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 09 Aug 2026 19:18:26 +0000
Message-ID: <550821.c5233409206@nixpkgs.nixlore.dev>
In-Reply-To: <550821@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#issuecomment-5233409206
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bug in 0.43, added a patch (not 100% convinced it's correct but it should be fine enough) and opened an issue upstream: https://gitlab.freedesktop.org/spice/spice-gtk/-/work_items/200

As for virt-manager failing, I'm pretty sure that's unrelated to this PR:
```
2026-08-09T18:59:47.9943500Z error: Cannot build '/nix/store/l3j5dwaqwaj3kfd4w69aqiig6hdv101z-python3.14-libvirt-python-12.4.0.drv'.
2026-08-09T18:59:48.0044800Z        Reason: builder failed with exit code 1.
2026-08-09T18:59:48.0145180Z        Output paths:
2026-08-09T18:59:48.0246060Z          /nix/store/8nh6rqbg3wrf38svbccrqb766ika70gk-python3.14-libvirt-python-12.4.0-dist
2026-08-09T18:59:48.0346370Z          /nix/store/b7b6ihnijrjkyfs3ndhchrngpkqraacf-python3.14-libvirt-python-12.4.0
2026-08-09T18:59:48.0447500Z        Last 25 log lines:
2026-08-09T18:59:48.0547830Z        > Executing pypaInstallPhase
2026-08-09T18:59:48.0648770Z        > Successfully installed libvirt_python-12.4.0-cp314-cp314-macosx_14_0_arm64.whl
2026-08-09T18:59:48.0748890Z        > Finished executing pypaInstallPhase
2026-08-09T18:59:48.0849360Z        > Running phase: pythonOutputDistPhase
2026-08-09T18:59:48.0950040Z        > Executing pythonOutputDistPhase
2026-08-09T18:59:48.1050510Z        > Finished executing pythonOutputDistPhase
2026-08-09T18:59:48.1151240Z        > Running phase: fixupPhase
2026-08-09T18:59:48.1252220Z        > checking for references to /nix/build/nix-25976-3848793802/ in /nix/store/b7b6ihnijrjkyfs3ndhchrngpkqraacf-python3.14-libvirt-python-12.4.0...
2026-08-09T18:59:48.1352710Z        > patching script interpreter paths in /nix/store/b7b6ihnijrjkyfs3ndhchrngpkqraacf-python3.14-libvirt-python-12.4.0
2026-08-09T18:59:48.1454680Z        > stripping (with command strip and flags -S) in  /nix/store/b7b6ihnijrjkyfs3ndhchrngpkqraacf-python3.14-libvirt-python-12.4.0/lib
2026-08-09T18:59:48.1556210Z        > checking for references to /nix/build/nix-25976-3848793802/ in /nix/store/8nh6rqbg3wrf38svbccrqb766ika70gk-python3.14-libvirt-python-12.4.0-dist...
2026-08-09T18:59:48.1656660Z        > patching script interpreter paths in /nix/store/8nh6rqbg3wrf38svbccrqb766ika70gk-python3.14-libvirt-python-12.4.0-dist
2026-08-09T18:59:48.1757700Z        > Executing pythonRemoveTestsDir
2026-08-09T18:59:48.1858420Z        > Finished executing pythonRemoveTestsDir
2026-08-09T18:59:48.1958520Z        > Running phase: installCheckPhase
2026-08-09T18:59:48.2059640Z        > no Makefile or custom installCheckPhase, doing nothing
2026-08-09T18:59:48.2159910Z        > Running phase: pythonCatchConflictsPhase
2026-08-09T18:59:48.2260060Z        > Running phase: pythonRemoveBinBytecodePhase
2026-08-09T18:59:48.2361140Z        > Running phase: pythonImportsCheckPhase
2026-08-09T18:59:48.2461620Z        > Executing pythonImportsCheckPhase
2026-08-09T18:59:48.2562030Z        > Check whether the following modules can be imported: libvirt
2026-08-09T18:59:48.2662750Z        > Auto configuration failed
2026-08-09T18:59:48.2764670Z        > 8272649600:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~CNqEugB7-7yoTeHDwKLZ0PRIsI79y9XP33qXeIo/Library/Caches/com.apple.xbs/TemporaryDirectory.MoIAiI/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
2026-08-09T18:59:48.2865360Z        > 8272649600:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~CNqEugB7-7yoTeHDwKLZ0PRIsI79y9XP33qXeIo/Library/Caches/com.apple.xbs/TemporaryDirectory.MoIAiI/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
2026-08-09T18:59:48.2867130Z        > 8272649600:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~CNqEugB7-7yoTeHDwKLZ0PRIsI79y9XP33qXeIo/Library/Caches/com.apple.xbs/TemporaryDirectory.MoIAiI/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:
2026-08-09T18:59:48.2868180Z        For full logs, run:
2026-08-09T18:59:48.2868620Z          nix log /nix/store/l3j5dwaqwaj3kfd4w69aqiig6hdv101z-python3.14-libvirt-python-12.4.0.drv
```
