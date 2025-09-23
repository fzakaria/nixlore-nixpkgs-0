From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] CMake 4 fixes for docker-tini, openhmd
Date: Tue, 23 Sep 2025 17:03:18 +0000
Message-ID: <445579.c3324865821@nixpkgs.nixlore.dev>
In-Reply-To: <445579@nixpkgs.nixlore.dev>
References: <445579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445579#issuecomment-3324865821
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing test fails in the same way without this applied:
```shell
$ nix build github:nixos/nixpkgs/master#tests.devShellTools.nixos --option builders ""
error: builder for '/nix/store/l047yrv1555s0s1jqpiwhfkmdg5m0i6i-vm-test-run-docker-tools-nix-shell.drv' failed with exit code 1;
       last 25 log lines:
       > docker # Creating layer 67 from paths: ['/nix/store/l19cddv64i52rhcwahif8sgyrd3mhiqb-binutils-wrapper-2.44']
       > docker # Creating layer 68 from paths: ['/nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0']
       > docker # Creating layer 69 from paths: ['/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0']
       > docker # Creating layer 70 from paths: ['/nix/store/jrw7q6v8q74hhv43zgpq7i4jmxj9nwlj-stdenv-linux']
       > docker # Creating layer 71 with customisation...
       > docker # Adding manifests...
       > docker # Done.
       > docker # [  676.188470] dockerd[882]: time="2025-09-23T17:02:49.259613784Z" level=info msg="Layer sha256:ceaac85cb0837ebe01ba634c9d6a06f9f8"
       > docker # [  676.203196] dockerd[882]: time="2025-09-23T17:02:49.274715145Z" level=info msg="Layer sha256:263c5a91d76cbe06ff38b36fa34afbafb8"
       > docker # [  676.210393] dockerd[882]: time="2025-09-23T17:02:49.282046803Z" level=info msg="Layer sha256:8dae808e589e787d98ff31a8f224aeb465"
       > docker # [  676.218424] dockerd[882]: time="2025-09-23T17:02:49.290127998Z" level=info msg="Layer sha256:2a44d47985b76bb6efb11a4b858967ceff"
       > docker # [  676.221186] dockerd[882]: time="2025-09-23T17:02:49.292887566Z" level=info msg="Layer sha256:2806b059b19eda00ba02bbe284c2467778"
       > docker # write /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on dee
       > docker: output:
       > !!! Test "buildNixShellImage: home directory is writable by default" failed with error: "command `/nix/store/a103729af9av5434qr1lpb0rcajnz0"
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 46, in <module>
       > !!!     docker.succeed(
       > !!! 
       > !!! RequestedAssertionFailed: command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (ex)
       > cleanup
       > kill machine (pid 9)
       > qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
       > kill vlan (pid 7)
       > (finished: cleanup, in 0.01 seconds)
```
Probably just needs `diskSize = …;` bumped in docker-tools-nix-shell.nix. I will address that later in a separate PR since it should target `master`.
