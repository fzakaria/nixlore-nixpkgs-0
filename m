From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.libplasma: Install generated headers
Date: Wed, 11 Mar 2026 13:10:18 +0000
Message-ID: <498862.c4039108760@nixpkgs.nixlore.dev>
In-Reply-To: <498862@nixpkgs.nixlore.dev>
References: <498862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498862#issuecomment-4039108760
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it locally fails with:
```
[994/2435] Building CXX object shell/CMakeFiles/plasmashell_osd.dir/osdwindow.cpp.o
FAILED: [code=1] shell/CMakeFiles/plasmashell_osd.dir/osdwindow.cpp.o
/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/g++ -DKCOREADDONS_LIB -DKF_DEPRECATED_WARNINGS_SINCE=0x60000 -DKF_DISABLE_DEPRECATED_BEFORE_AND_AT=0x56200 -DPLASMA_DEPRECATED="" -DQT_CORE_LIB -DQT_DEPRECATED_WARNINGS -DQT_DEPRECATED_WARNINGS_SINCE=0x60000 -DQT_DIS>
In file included from /nix/store/l6zf53xzf48hkwipxd8i03bkaivwi85f-libplasma-6.6.2-dev/include/PlasmaQuick/PlasmaQuick/PlasmaShellWaylandIntegration:1,
                 from /build/plasma-workspace-6.6.2/shell/osdwindow.cpp:10:
/nix/store/l6zf53xzf48hkwipxd8i03bkaivwi85f-libplasma-6.6.2-dev/include/PlasmaQuick/plasmaquick/plasmashellwaylandintegration.h:14:10: fatal error: qwayland-plasma-shell.h: No such file or directory
   14 | #include "qwayland-plasma-shell.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```

Commit: `90262a3a4bde5120a24b8ddbf88ecf42301e8225`

It just downloaded the build for `plasma-workspace` for me (which it did not do before). When rebuilding my system, it still fails, probably because I have some custom `plasma-pa` patch that changes the hash of `plasma-workspace`.
