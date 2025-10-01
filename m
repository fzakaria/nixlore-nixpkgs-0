From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "treewide: undo changes causing rebuilds"
Date: Wed, 01 Oct 2025 16:47:58 +0000
Message-ID: <447736.c3357256333@nixpkgs.nixlore.dev>
In-Reply-To: <447736@nixpkgs.nixlore.dev>
References: <447736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447736#issuecomment-3357256333
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started running a local nixpkgs-review against master, and it got this far before I killed it because I didn't want to spend all day building wines:

```
--------- Impacted packages on 'x86_64-linux' ---------
69 packages updated:
airwave ankama-launcher dxvk exact-audio-copy heroic heroic-unwrapped iscc opentrack pipelight playonlinux q4wine slushload synthesia vinegar virt-v2v vkd3d vkd3d-proton vtfedit winbox wine wine wine wine wine wine wine wine wine wine-staging wine-staging wine-staging wine-wow wine-wow wine-wow wine-wow wine-wow wine-wow wine-wow wine-wow wine-wow-staging wine-wow-staging wine-wow-yabridge wine-wow64 wine-wow64 wine-wow64 wine-wow64 wine-wow64 wine-wow64 wine-wow64 wine-wow64 wine-wow64 wine-wow64-staging wine-wow64-staging wine-wow64-yabridge wine-yabridge wine64 wine64 wine64 wine64 wine64 wine64 wine64 wine64 wine64-staging wine64-staging wine64-yabridge wineasio yabridge yabridgectl

warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/qj6hnl0fc91wpngfsw8z832y3vx8s5hp-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/david/.cache/nixpkgs-review/rev-b8cf634aa1f64ff828a2fe5c729ddce490deab28/nixpkgs nixpkgs-overlays=/tmp/tmpsqwaq65j' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/david/.cache/nixpkgs-review/rev-b8cf634aa1f64ff828a2fe5c729ddce490deab28/nixpkgs --argstr nixpkgs-config-path /tmp/tmp6r3fxg2o.nix --argstr attrs-path /home/david/.cache/nixpkgs-review/rev-b8cf634aa1f64ff828a2fe5c729ddce490deab28/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
warning: download buffer is full; consider increasing the 'download-buffer-size' setting
error: builder for '/nix/store/9hswr68apsa2nh841y5bh9pc7iby2yh6-wine-wow-10.0.drv' failed with exit code 1;
       last 12 log lines:
       > Using udevCheckHook
       > Using udevCheckHook
       > unpacking source archive /nix/store/j4hjkzmk1dxvr6v579i652m66w3d8b46-wine-10.0.tar.xz
       > source root is wine-10.0
       > setting SOURCE_DATE_EPOCH to timestamp 1737477736 of file "wine-10.0/tools/wrc/wrctypes.h"
       > applying patch /nix/store/kj6d5f41h1wnngxhvz9l8qxyh4nj5i8d-source/fix-xembed-wine-windows.patch
       > patching file dlls/winex11.drv/event.c
       > Hunk #1 FAILED at 1036.
       > 1 out of 1 hunk FAILED -- saving rejects to file dlls/winex11.drv/event.c.rej
       > patching file dlls/winex11.drv/window.c
       > Hunk #1 FAILED at 1131.
       > 1 out of 1 hunk FAILED -- saving rejects to file dlls/winex11.drv/window.c.rej
       For full logs, run:
         nix log /nix/store/9hswr68apsa2nh841y5bh9pc7iby2yh6-wine-wow-10.0.drv
error: 1 dependencies of derivation '/nix/store/554xq3g3dl0p49ajaix84pvjyd6bxz7h-airwave-1.3.3.drv' failed to build
[12/96/156 built (1 failed), 261 copied (18746.3/18747.3 MiB), 3921.1 MiB DL] building wine-10.0 (buildPhase):   -mpreferred-stack-boundary=2 -gdwarf-4 -g -O2
```

`airwave` is an unfree package that's failing in the same way on my merge base.
