From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.linuxPackages: fix kernel modules building by setting makeFlags
Date: Mon, 01 Sep 2025 17:00:15 +0000
Message-ID: <430035.r3174229571@nixpkgs.nixlore.dev>
In-Reply-To: <430035@nixpkgs.nixlore.dev>
References: <430035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430035#pullrequestreview-3174229571
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sadly `nixpkgs-review pr` ditches all `pkgsLLVM.*` from the generated `attrs-path`. I've tried:
```sh
nixpkgs-review pr 430035 -p linuxPackages.acer-wmi-battery -p linuxPackages.ajantv2 -p linuxPackages.asus-ec-sensors -p linuxPackages.facetimehd -p linuxPackages.hpuefi-mod -p linuxPackages.it87 -p linuxPackages.kvmfr -p linuxPackages.liquidtux -p linuxPackages.new-lg4ff -p linuxPackages.r8125 -p linuxPackages.system76 -p linuxPackages.system76-io -p linuxPackages.tt-kmd -p linuxPackages.universal-pidff -p linuxPackages.vendor-reset -p linuxPackages.xone -p linuxPackages.xpad-noone -p pkgsLLVM.linuxPackages.acer-wmi-battery -p pkgsLLVM.linuxPackages.ajantv2 -p pkgsLLVM.linuxPackages.asus-ec-sensors -p pkgsLLVM.linuxPackages.facetimehd -p pkgsLLVM.linuxPackages.hpuefi-mod -p pkgsLLVM.linuxPackages.it87 -p pkgsLLVM.linuxPackages.kvmfr -p pkgsLLVM.linuxPackages.liquidtux -p pkgsLLVM.linuxPackages.new-lg4ff -p pkgsLLVM.linuxPackages.r8125 -p pkgsLLVM.linuxPackages.system76 -p pkgsLLVM.linuxPackages.system76-io -p pkgsLLVM.linuxPackages.tt-kmd -p pkgsLLVM.linuxPackages.universal-pidff -p pkgsLLVM.linuxPackages.vendor-reset -p pkgsLLVM.linuxPackages.xone -p pkgsLLVM.linuxPackages.xpad-noone
```

Instead, I relied to normal tooling (cherry-picked this commit over nixos-unstable-small that includes known dependency): 
```plain
╰─λ nix build --no-link .#pkgsLLVM.linuxPackages.{acer-wmi-battery,ajantv2,asus-ec-sensors,facetimehd,hpuefi-mod,it87,kvmfr,liquidtux,new-lg4ff,r8125,system76,system76-io,tt-kmd,universal-pidff,vendor-reset,xone,xpad-noone} --print-out-paths
/nix/store/cq4zhkmhjvf35s395h4q2llz40wy4b24-acer-wmi-battery-x86_64-unknown-linux-gnu-6.12.44-0.1.0-unstable-2025-04-24
/nix/store/878vdwpqiii8cifmzdxrgi714qg9jiz5-ajantv2-module-17.5.0-6.12.44-x86_64-unknown-linux-gnu
/nix/store/pyz285m2ljz4qq6avmjjbqp2dcypam0y-asus-ec-sensors-0.1.0-unstable-2025-01-10-6.12.44-x86_64-unknown-linux-gnu
/nix/store/rfiykrrxjmgnbgshpwr66k39z2bikxrp-facetimehd-0.6.13-6.12.44-x86_64-unknown-linux-gnu
/nix/store/6lsrvqj9x5bqqypz7yfpzvc1h8qd29s7-hpuefi-mod-x86_64-unknown-linux-gnu-3.05
/nix/store/wsv7kn9dc99mv1pjgvfadvhdm9rahy2n-it87-unstable-2024-06-09-6.12.44-x86_64-unknown-linux-gnu
/nix/store/2159aygz8jrgirq3lny10zxwn8lsgdsb-kvmfr-x86_64-unknown-linux-gnu-B7
/nix/store/8vihff287axb2aq4nbbw357kapsmmp7i-liquidtux-0.1.0-unstable-2025-01-16-6.12.44-x86_64-unknown-linux-gnu
/nix/store/412bl9n29fpv0yla036nad65cwn0wlca-new-lg4ff-x86_64-unknown-linux-gnu-0.5.0
/nix/store/d8zaxh50kpkhx747id94fy366kgllm7a-r8125-x86_64-unknown-linux-gnu-9.016.00
/nix/store/l4mqjcnfiaarywwkb72ggaibsf3l0y8x-system76-module-1.0.17-6.12.44-x86_64-unknown-linux-gnu
/nix/store/98xmvcmmnikvf37x0syjajg03qbq82gm-system76-io-module-1.0.4-6.12.44-x86_64-unknown-linux-gnu
/nix/store/99dbcw22cbjqq2x1agn1wxxizzcn2xpp-tt-kmd-x86_64-unknown-linux-gnu-2.0.0
/nix/store/s8si8qdqbbbascdaxf1b5q5y45fclj23-universal-pidff-x86_64-unknown-linux-gnu-0.2.0
/nix/store/kxip23vs6azdi67vb3hdi88zi11g6n5i-vendor-reset-x86_64-unknown-linux-gnu-unstable-2024-04-16-6.12.44
/nix/store/43zi0a60n4l5rphygi3x6pc7hypn8r9b-xone-x86_64-unknown-linux-gnu-0.4.3
/nix/store/js20m8xfn56g2q0sjandinssnk6lmdw6-xpad-noone-x86_64-unknown-linux-gnu-0-unstable-2024-01-10
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
