From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.8.10 -> 0.8.12
Date: Fri, 27 Mar 2026 17:43:31 +0000
Message-ID: <503761.c4144231863@nixpkgs.nixlore.dev>
In-Reply-To: <503761@nixpkgs.nixlore.dev>
References: <503761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503761#issuecomment-4144231863
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada since I pushed a commit to relax the protobuf dep in the library I can't run nixpkgs-review but here's my output from a local failure
```sh
git checkout 26b31cf43285ba1fe1292c2c00ff593d0598b949
nix-build -A open-webui.passthru.tests
```
Trailing end of the failure
```
...
Successfully built weaviate_client-4.20.4-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/weaviate_client-4.20.4...OK
Repacking wheel as ./weaviate_client-4.20.4-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weaviate_client-4.20.4-py3-none-any.whl
  - protobuf<7.0.0,>=4.21.6 not satisfied by version 7.34.0
error: builder for '/nix/store/4pyicsnanzlx4dpkfh5n94fm905wgm90-python3.13-weaviate-client-4.20.4.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'weaviate/rbac/sync.pyi'
       > adding 'weaviate/users/__init__.py'
       > adding 'weaviate/users/async_.py'
       > adding 'weaviate/users/async_.pyi'
       > adding 'weaviate/users/base.py'
       > adding 'weaviate/users/sync.py'
       > adding 'weaviate/users/sync.pyi'
       > adding 'weaviate/users/users.py'
       > adding 'weaviate_client-4.20.4.dist-info/licenses/LICENSE'
       > adding 'weaviate_client-4.20.4.dist-info/METADATA'
       > adding 'weaviate_client-4.20.4.dist-info/WHEEL'
       > adding 'weaviate_client-4.20.4.dist-info/top_level.txt'
       > adding 'weaviate_client-4.20.4.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built weaviate_client-4.20.4-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/weaviate_client-4.20.4...OK
       > Repacking wheel as ./weaviate_client-4.20.4-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for weaviate_client-4.20.4-py3-none-any.whl
       >   - protobuf<7.0.0,>=4.21.6 not satisfied by version 7.34.0
       For full logs, run:
         nix log /nix/store/4pyicsnanzlx4dpkfh5n94fm905wgm90-python3.13-weaviate-client-4.20.4.drv
error: 1 dependencies of derivation '/nix/store/yjknl4ghmbwl3clsnsxyh0vxxdby3pbh-open-webui-0.8.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/palaw61jpb8wf6xw1w15s3c7q1q4zzbh-unit-open-webui.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kn20ixxrxq49mzn0m04dmwhna03jq866-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4djq7ys603cip30v3fd7ynffw6r5z67y-etc.drv' failed to build
building '/nix/store/g670addmwq8a8vbaj4b81mq7c24bvs00-perl-5.42.0-env.drv'...
error: 1 dependencies of derivation '/nix/store/b28pijdg513qkd01rryi39fln29shhqk-nixos-system-machine-test.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rl8rcj5n6yhpvy7pssn8vawdhxl63nzx-activate.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xki5h42s2admi7d4wz1kk58lpif94zjk-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sxxixv6aa6mjf0amqjzfrnyvxyvjb0x1-run-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a8mmfl1khvm1gk6n673i989dyilyf944-closure-info.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lkla7xsvvc9w11m67alzqi69d8b1b2c0-nixos-test-driver-open-webui.drv' failed to build
error: 1 dependencies of derivation '/nix/store/501pj4rpf9wwm7bjcqbph4qd1vs4q2hd-vm-test-run-open-webui.drv' failed to build
```
If I try to deploy without the `weviate` fix on my host I run into the same error, so I'm guessing we need `weviate` to deploy the service but not build the open-webui package. That's as far as I've gotten in researching, LMK if you'd like me to drop the commit/do something different.
