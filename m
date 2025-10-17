From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Love darwin fix updated
Date: Fri, 17 Oct 2025 17:18:18 +0000
Message-ID: <452982.c3416425635@nixpkgs.nixlore.dev>
In-Reply-To: <452982@nixpkgs.nixlore.dev>
References: <452982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452982#issuecomment-3416425635
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs review gave the following output:

 ```
 > nix-shell -p nixpkgs-review --run "nixpkgs-review pr 452982"
 [...]
error: Cannot build '/nix/store/wj15mvyks8an0vkg3pjdmwzqgk4ad1i0-ccloader-11.4.2.drv'.
       Reason: builder failed with exit code 127.
       Output paths:
         /nix/store/v0jz841aqcd6klf2n6cw688cibyk2yzc-ccloader-11.4.2
       Last 9 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/yc9sgnsbyhrkajg050cs1amrrgiqh1rv-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > /nix/store/qi9g4qs1cx0yalsivaa7j5jj6xz5n3af-stdenv-darwin/setup: line 1766: gcc: command not found
       For full logs, run:
         nix log /nix/store/wj15mvyks8an0vkg3pjdmwzqgk4ad1i0-ccloader-11.4.2.drv
error: Cannot build '/nix/store/c5mdf0gh7q3njn3r0zyq18kk22625cj6-techmino-0.17.21.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9fwcjg9p0n19az63nppplr4xgb2c9f8p-techmino-0.17.21
error: Cannot build '/nix/store/l2jfl6zsdabcg4ss527nzaikg85abf26-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/idw3r5iril4grsfy0y290rm8qwd1szzk-review-shell

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/452982
--------- Report for 'aarch64-darwin' ---------
1 package failed to build:
techmino

5 packages built:
hawkthorne-journey honey-home love vrrtest wireworld

Logs can be found under:
/Users/danny/.cache/nixpkgs-review/pr-452982/logs

warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
[...]
error: build log of '/nix/store/c5mdf0gh7q3njn3r0zyq18kk22625cj6-techmino-0.17.21.drv^*' is not available
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
error: build log of '/nix/store/9fwcjg9p0n19az63nppplr4xgb2c9f8p-techmino-0.17.21' is not available
```

Building `techmino` failed because of a dependency issue with ccloader. The error shows `gcc: command not found in the ccloader build`, which suggests a missing build dependency. It is not related to my Love2D changes, it's a separate issue with the techmino package and its ccloader dependency. This is likely a pre-existing issue in nixpkgs.
