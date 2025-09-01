From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] nixos/lomiri: Exclude Morph Browser by default
Date: Mon, 01 Sep 2025 23:34:12 +0000
Message-ID: <439340.c3243401597@nixpkgs.nixlore.dev>
In-Reply-To: <439340@nixpkgs.nixlore.dev>
References: <439340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439340#issuecomment-3243401597
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.lomiri` fails/times out on x86_64-linux.

```
error: builder for '/nix/store/s6l87ll5jlq2jb8vg2p1rb68khybk48x-vm-test-run-lomiri-desktop-appinteractions.drv' failed with exit code 143;
       last 25 log lines:
       > machine # [  354.392704] lomiri-system-settings[1569]: file:///nix/store/sbqmi6890nz75dbqq0pqbjscg5775awa-lomiri-system-settings-1.3.2/shg
       > machine # [  354.395487] lomiri-system-settings[1569]: file:///nix/store/sbqmi6890nz75dbqq0pqbjscg5775awa-lomiri-system-settings-1.3.2/shg
       > machine # [  354.414889] lomiri-system-settings[1569]: file:///nix/store/sbqmi6890nz75dbqq0pqbjscg5775awa-lomiri-system-settings-1.3.2/sh}
       > machine # [  354.419542] lomiri-system-settings[1569]: /build/source/import/Lomiri/Content/contenttransfer.cpp 361 updateState void Conte4
       > machine # [  354.422316] lomiri-system-settings[1569]: /build/source/import/Lomiri/Content/contenttransfer.cpp 84 state ContentTransfer::t
       > machine # [  354.423706] lomiri-system-settings[1569]: /build/source/import/Lomiri/Content/contenttransfer.cpp 84 state ContentTransfer::t
       > machine # [  354.425107] lomiri-system-settings[1569]: /build/source/import/Lomiri/Content/contenttransfer.cpp 84 state ContentTransfer::t
       > machine # [  354.492820] lomiri-system-settings[1569]: /build/source/src/com/lomiri/content/detail/handler.cpp 58 HandleImport void com::"
       > machine # [  354.499212] lomiri-system-settings[1569]: /build/source/src/com/lomiri/content/detail/handler.cpp 61 HandleImport void com::4
       > machine # [  354.503304] lomiri-system-settings[1569]: /build/source/import/Lomiri/Content/contenttransfer.cpp 361 updateState void Conte4
       > machine # [  354.506046] lomiri-system-settings[1569]: /build/source/import/Lomiri/Content/contenttransfer.cpp 84 state ContentTransfer::t
       > machine # [  354.507627] lomiri-system-settings[1569]: /build/source/import/Lomiri/Content/contenttransfer.cpp 84 state ContentTransfer::t
       > machine # [  354.509152] lomiri-system-settings[1569]: /build/source/import/Lomiri/Content/contenttransfer.cpp 84 state ContentTransfer::t
       > machine # [  354.946607] lomiri-system-settings[1569]: /build/source/src/com/lomiri/content/hub.cpp 143 eventFilter virtual bool com::lomd
       > machine: (finished: must succeed: sleep 2, in 2.02 seconds)
       > machine: must succeed: sleep 30
       > machine: (finished: must succeed: sleep 30, in 30.02 seconds)
       > machine: waiting for Photos to appear on screen
       > machine # [  910.301464] systemd[1]: Starting Cleanup of Temporary Directories...
       > machine # [  910.411054] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
       > machine # [  910.413358] systemd[1]: Finished Cleanup of Temporary Directories.
       > timeout reached; test terminating...
       > kill machine (pid 9)
       > qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/bin/python3.12)
       > Terminated
```
