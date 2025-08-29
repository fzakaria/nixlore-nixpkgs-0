From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuned: ppd support is not enabled as expected
Date: Fri, 29 Aug 2025 17:05:07 +0000
Message-ID: <437649.c3237680528@nixpkgs.nixlore.dev>
In-Reply-To: <437649@nixpkgs.nixlore.dev>
References: <437649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437649#issuecomment-3237680528
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs to be one of the names in `ls $(nix build nixpkgs#tuned.out --print-out-paths --no-link)/lib/tuned/profiles`

```
accelerator-performance  balanced-battery            desktop-powersave    laptop-battery-powersave  openshift                postgresql              sap-hana            spindown-disk
atomic-guest             cpu-partitioning            enterprise-storage   latency-performance       openshift-control-plane  powersave               sap-hana-kvm-guest  throughput-performance
atomic-host              cpu-partitioning-powersave  hpc-compute          mssql                     openshift-node           realtime                sap-netweaver       virtual-guest
aws                      default                     intel-sst            network-latency           optimize-serial-console  realtime-virtual-guest  server-powersave    virtual-host
balanced                 desktop                     laptop-ac-powersave  network-throughput        oracle                   realtime-virtual-host   spectrumscale-ece
```

edit: but powersave is obviously there; nevermind
