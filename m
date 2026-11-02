From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.aw-core
Date: Mon, 02 Nov 2026 08:16:35 +0000
Message-ID: <579223.c6572359354@nixpkgs.nixlore.dev>
In-Reply-To: <579223@nixpkgs.nixlore.dev>
References: <579223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579223#issuecomment-6572359354
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhh, I'm still getting build failures, even if hydra has built 0.5.18 <https://hydra.nixos.org/eval/1830926?filter=python314Packages.aw-core&compare=1830848&full=>

It seems like something tries to use 0.5.17, but I can't locate the dependency that uses it (it is very likely that `python314Packages.aw-core` is itself trying to build 0.5.17).

I simply have `activitywatch` on my list of packages.

`$ nix-build https://releases.nixos.org/nixos/unstable/nixos-26.11pre1105037.1c89083e451e/nixexprs.tar.zst --attr python314Packages.aw-core --no-out-link` fails
`nix-build https://github.com/NixOS/nixpkgs/tarball/1c89083e451e891152365b799595cf7790a43325 --attr python314Packages.aw-core --no-out-link` fails too

I don't understand
```log
$ nix-build https://releases.nixos.org/nixos/unstable/nixos-26.11pre1105037.1c89083e451e/nixexprs.tar.zst --attr activitywatch --no-out-linkthese 7 derivations will be built:
  /nix/store/16432hbdh33sp4xa5zkhign9nbrgdj3f-python3.14-aw-core-0.5.17.drv
  /nix/store/6nbnlzd6047ag5z0xlhkhi4n4xzvr97r-python3.14-aw-client-0.5.15.drv
  /nix/store/1rb9j56ziz238i5l8x78n9g6brkd09qv-aw-notify-0.13.2.drv
  /nix/store/25qkm54xnkck00i16f110kc52svzfwqm-aw-qt-0.13.2.drv
  /nix/store/4ispc111zqcl22nr50jijmnf2b4m1icy-aw-watcher-afk-0.13.2.drv
  /nix/store/nq7fg1fl9nn27j5kyl1nv1jfpgc8gjs4-aw-watcher-window-0.13.2.drv
  /nix/store/a166hrn0qr5gasw8di85f26hkn8xdmzc-activitywatch-0.13.2.drv
these 26 paths will be fetched (266.02 MiB download, 861.92 MiB unpacked):
  /nix/store/pfzcs6qdbccca95dq654xic5q9pmrysr-chromaprint-1.6.1
  /nix/store/16k6l79aqwqsghx2ffybvrk60cmbckma-ffmpeg-9.0.2-lib
  /nix/store/gigq5z804yy6dvjim02cqci7q2gi5420-gst-plugins-bad-1.28.7
  /nix/store/v5193p954af7qq0nkz5x6akikzryhz89-openal-soft-1.24.3
  /nix/store/5a9rxz4a007rixz82yr0mq5kwvp6ynri-perl5.42.3-Net-DBus-1.2.0
  /nix/store/5y17kn0fsnky81yvwkjkcbcvaq1nqb05-perl5.42.3-XML-Twig-3.54
  /nix/store/wfi1i34azyilqvh1q74fbr0p5rc78fmq-pipewire-1.6.9
  /nix/store/4r813zba9qljf6a9gn6c13mx46jrxpr1-python3.14-pyqt6-6.11.0
  /nix/store/nlhlkfmfk51glfazcswwb9rv01n2d5wc-python3.14-pyqt6-6.11.0-dev
  /nix/store/h7wxgv3wpq6vm4367px3jdg7k4dhf1hz-qtbase-6.12.0
  /nix/store/9v6cwi3pgzdvd35n14078xzxqxmicpyd-qtbase-6.12.0-dev
  /nix/store/raxghyjk99311x0smqaw2rilndqsskd7-qtbase-6.12.0-only-plugins-qml
  /nix/store/0jnxd2cwya279hyr7hmklbpdb0298lg1-qtdeclarative-6.12.0
  /nix/store/slirvfbvh9rd79v9mkshyqccvx5m53ga-qtmultimedia-6.12.0
  /nix/store/68cj39n0lfzv2ir5cs3wnbpcvh3wlrlv-qtpositioning-6.12.0
  /nix/store/ywi9r8jfbjvv2b3zp8z2gd8bkpl0k3b9-qtquick3d-6.12.0
  /nix/store/70pdr4yz2pr6n192sy85zg2jnhc0pan5-qtserialport-6.12.0
  /nix/store/0s4y08zgln1l8wm0r2b8z7xmy9rjdhdj-qtshadertools-6.12.0
  /nix/store/bvxq2y3x83szsy0pr0qzg9gir9pj5ig7-qtspeech-6.12.0
  /nix/store/nyx96wpisw31igf30jxzrs8sbdi9drh1-qtsvg-6.12.0
  /nix/store/2rqf4h87qfmmhg9fki23y23fmla9x2nb-qtsvg-6.12.0-dev
  /nix/store/g5mwj457dby2bi9z0pbiklbb4gxkwssb-qtwebchannel-6.12.0
  /nix/store/g87jj884gdl8slf924c0fvpz221g5mjz-qtwebengine-6.140.0-rc
  /nix/store/lyzcr3v9ki4pv25hgqgrsrpxg8v1bcrz-qtwebsockets-6.12.0
  /nix/store/g1l5za90vfzvjsm9nf62rs7hl3qg6bb7-wrap-qt6-apps-hook
  /nix/store/yn602dqg2wgz144brfw20h4jhgs4m7ji-xdg-utils-1.2.1
copying path '/nix/store/h7wxgv3wpq6vm4367px3jdg7k4dhf1hz-qtbase-6.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/16k6l79aqwqsghx2ffybvrk60cmbckma-ffmpeg-9.0.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wfi1i34azyilqvh1q74fbr0p5rc78fmq-pipewire-1.6.9' from 'https://cache.nixos.org'...
copying path '/nix/store/pfzcs6qdbccca95dq654xic5q9pmrysr-chromaprint-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5y17kn0fsnky81yvwkjkcbcvaq1nqb05-perl5.42.3-XML-Twig-3.54' from 'https://cache.nixos.org'...
building '/nix/store/16432hbdh33sp4xa5zkhign9nbrgdj3f-python3.14-aw-core-0.5.17.drv'...
structuredAttrs is enabled
copying path '/nix/store/5a9rxz4a007rixz82yr0mq5kwvp6ynri-perl5.42.3-Net-DBus-1.2.0' from 'https://cache.nixos.org'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
copying path '/nix/store/yn602dqg2wgz144brfw20h4jhgs4m7ji-xdg-utils-1.2.1' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/avchniml3ml12jmzkzx59dlg4276yd39-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/utils.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
copying path '/nix/store/v5193p954af7qq0nkz5x6akikzryhz89-openal-soft-1.24.3' from 'https://cache.nixos.org'...
* Building wheel...
copying path '/nix/store/gigq5z804yy6dvjim02cqci7q2gi5420-gst-plugins-bad-1.28.7' from 'https://cache.nixos.org'...
Successfully built aw_core-0.5.17-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aw_core-0.5.17...OK
Repacking wheel as ./aw_core-0.5.17-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aw_core-0.5.17-py3-none-any.whl
copying path '/nix/store/9v6cwi3pgzdvd35n14078xzxqxmicpyd-qtbase-6.12.0-dev' from 'https://cache.nixos.org'...
  - peewee==3.* not satisfied by version 4.4.0
error: builder for '/nix/store/16432hbdh33sp4xa5zkhign9nbrgdj3f-python3.14-aw-core-0.5.17.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/avchniml3ml12jmzkzx59dlg4276yd39-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/utils.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built aw_core-0.5.17-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/aw_core-0.5.17...OK
       > Repacking wheel as ./aw_core-0.5.17-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for aw_core-0.5.17-py3-none-any.whl
       >   - peewee==3.* not satisfied by version 4.4.0
       For full logs, run:
              nix log /nix/store/16432hbdh33sp4xa5zkhign9nbrgdj3f-python3.14-aw-core-0.5.17.drv
error: 1 dependencies of derivation '/nix/store/6nbnlzd6047ag5z0xlhkhi4n4xzvr97r-python3.14-aw-client-0.5.15.drv' failed to build
error: 1 dependencies of derivation '/nix/store/25qkm54xnkck00i16f110kc52svzfwqm-aw-qt-0.13.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1rb9j56ziz238i5l8x78n9g6brkd09qv-aw-notify-0.13.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nq7fg1fl9nn27j5kyl1nv1jfpgc8gjs4-aw-watcher-window-0.13.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ispc111zqcl22nr50jijmnf2b4m1icy-aw-watcher-afk-0.13.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a166hrn0qr5gasw8di85f26hkn8xdmzc-activitywatch-0.13.2.drv' failed to build
```
```log
$ nix-build https://releases.nixos.org/nixos/unstable/nixos-26.11pre1105037.1c89083e451e/nixexprs.tar.zst --attr python314Packages.aw-core --no-out-link

this derivation will be built:
  /nix/store/16432hbdh33sp4xa5zkhign9nbrgdj3f-python3.14-aw-core-0.5.17.drv
building '/nix/store/16432hbdh33sp4xa5zkhign9nbrgdj3f-python3.14-aw-core-0.5.17.drv'...
structuredAttrs is enabled
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/avchniml3ml12jmzkzx59dlg4276yd39-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/utils.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built aw_core-0.5.17-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aw_core-0.5.17...OK
Repacking wheel as ./aw_core-0.5.17-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aw_core-0.5.17-py3-none-any.whl
  - peewee==3.* not satisfied by version 4.4.0
error: builder for '/nix/store/16432hbdh33sp4xa5zkhign9nbrgdj3f-python3.14-aw-core-0.5.17.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/avchniml3ml12jmzkzx59dlg4276yd39-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/utils.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built aw_core-0.5.17-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/aw_core-0.5.17...OK
       > Repacking wheel as ./aw_core-0.5.17-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for aw_core-0.5.17-py3-none-any.whl
       >   - peewee==3.* not satisfied by version 4.4.0
       For full logs, run:
              nix log /nix/store/16432hbdh33sp4xa5zkhign9nbrgdj3f-python3.14-aw-core-0.5.17.drv
```
