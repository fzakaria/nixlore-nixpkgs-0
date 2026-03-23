From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: Disable Cgo to build a static executable
Date: Mon, 23 Mar 2026 14:51:36 +0000
Message-ID: <486452.c4111228040@nixpkgs.nixlore.dev>
In-Reply-To: <486452@nixpkgs.nixlore.dev>
References: <486452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486452#issuecomment-4111228040
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis This broke `aarch64-darwin`:
```
removing 'home-manager-path'
error: Cannot build '/nix/store/6502yavrjbrpi7drfyhb03dslmx7zvwj-direnv-2.37.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/79ckld4lzny6782ibl5jh3gbpqfq3v68-direnv-2.37.1
       Last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/p8ywg6cpcln89lfcd8msn7sqvsajzy60-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > go build -ldflags '-linkmode=external -X main.bashPath=/nix/store/my9bsdsfxcaxkb400i4xvvh1ahb8pybs-bash-interactive-5.3p9/bin/bash' -o direnv
       > -linkmode=external requires external (cgo) linking, but cgo is not enabled
       > make: *** [GNUmakefile:68: direnv] Error 1
       For full logs, run:
         nix log /nix/store/6502yavrjbrpi7drfyhb03dslmx7zvwj-direnv-2.37.1.drv
error: Cannot build '/nix/store/903az1d3gjqdcgycnivf3mdxqmcj9a0s-hm_..zshrc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pjlhx6z4z22s6zn5pfmf7q9qgxc76blh-hm_..zshrc
error: Cannot build '/nix/store/k5d5sn7rf3ibkdh26kk8f7fgzk11684x-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2s16kz4iiw5f5al4q7bavqr1zp1w2c6q-home-manager-fonts
error: Cannot build '/nix/store/iwf0cvmzix4ibyr457w2zbj2dwbhvab2-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kqck91c8f2ivprml1rh59gdijrc72pjj-home-manager-path
error: Cannot build '/nix/store/wc17avfwdq34w8gd8www4qij9f1y1nn9-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lh899bpqjvcbpr36qyx12l8y3yf3i25m-home-manager-generation
```
