From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2026.2 -> 2026.3
Date: Tue, 01 Sep 2026 10:04:30 +0000
Message-ID: <558694.c5492302154@nixpkgs.nixlore.dev>
In-Reply-To: <558694@nixpkgs.nixlore.dev>
References: <558694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558694#issuecomment-5492302154
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An unfortunate aspect is that this release breaks compatibility with the 5.10 kernel that is still present in nixpkgs:

```
--------- Report for 'aarch64-linux' ---------
4 packages marked as broken and skipped:
linuxKernel.packages.linux_xanmod.batman_adv linuxKernel.packages.linux_xanmod_latest.batman_adv linuxKernel.packages.linux_xanmod_stable.batman_adv linuxKernel.packages.linux_zen.batman_adv

1 package failed to build:
linuxKernel.packages.linux_5_10.batman_adv

1 test built:
nixosTests.systemd-networkd-batadv

9 packages built:
alfred batctl linuxKernel.packages.linux_5_15.batman_adv linuxKernel.packages.linux_6_1.batman_adv linuxKernel.packages.linux_6_12.batman_adv linuxKernel.packages.linux_6_18.batman_adv linuxKernel.packages.linux_6_6.batman_adv linuxKernel.packages.linux_7_1.batman_adv linuxKernel.packages.linux_7_2.batman_adv
```

```
$ nix log /nix/store/haqmlzqszcfy7mhwjv4lybda9sz8wc6m-batman-adv-2026.3-5.10.268.drv
Running phase: unamePreHook
@nix { "action": "setPhase", "phase": "unamePreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/clv98l0nphsasj7pprgqcjy83cmg3cyi-batman-adv-2026.3.tar.gz
source root is batman-adv-2026.3
setting SOURCE_DATE_EPOCH to timestamp 1788177302 of file "batman-adv-2026.3/net/batman-adv/version.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/z3x2qxagi8wqfx9n59frhdyml7njr9z2-bash-5.3p15/bin/bash CC=/nix/store/pbhbzkcvlr4h63bh9w0hin5sbflqdg08-gcc-15.3.0/bin/gcc LD=/nix/store/bii425l899y52i6rv7zd1yq738rrha1m-binutils-2.46/bin/ld AR=/nix/store/bv4iz5h4bsy9ivn45c71j78m8rq233ss-gcc-wrapper-15.3.0/bin/ar NM=/nix/store/bv4iz5h4bsy9ivn45c71j78m8rq233ss-gcc-wrapper-15.3.0/bin/nm STRIP=/nix/store/bii425l899y52i6rv7zd1yq738rrha1m-binutils-2.>
/build/batman-adv-2026.3/gen-compat-autoconf.sh /build/batman-adv-2026.3/compat-autoconf.h
make -C /nix/store/73swilkfww0vc50qwjwr97liqgf63nwv-linux-5.10.268-dev/lib/modules/5.10.268/build M=/build/batman-adv-2026.3 PWD=/build/batman-adv-2026.3 REVISION= CONFIG_BATMAN_ADV=m CONFIG_BATMAN_ADV_DEBUG=n CONFIG_BATMAN_ADV_BLA=y CONFIG_BATMAN_ADV_DAT=y CONFIG_BATMAN_ADV_MCAST=y CONFIG_BATMAN_ADV_TRACING=n CONFIG_BATMAN_ADV_BATMAN_V=y INSTALL_MOD_PATH=/nix/store/g1yx7j4mqb4jc2hf2g26sgs6d63dmfw1-batman-adv-2026.3-5.10.>
make[1]: Entering directory '/nix/store/73swilkfww0vc50qwjwr97liqgf63nwv-linux-5.10.268-dev/lib/modules/5.10.268/build'
  CC [M]  /build/batman-adv-2026.3/net/batman-adv/bat_algo.o
In file included from /build/batman-adv-2026.3/net/batman-adv/main.h:204,
                 from /build/batman-adv-2026.3/net/batman-adv/bat_algo.c:7:
/build/batman-adv-2026.3/compat-include/linux/if_vlan.h:16:35: error: redefinition of 'skb_vlan_eth_hdr'
   16 | static inline struct vlan_ethhdr *skb_vlan_eth_hdr(const struct sk_buff *skb)
      |                                   ^~~~~~~~~~~~~~~~
In file included from /build/batman-adv-2026.3/compat-include/linux/if_vlan.h:7:
/nix/store/73swilkfww0vc50qwjwr97liqgf63nwv-linux-5.10.268-dev/lib/modules/5.10.268/source/include/linux/if_vlan.h:66:35: note: previous definition of 'skb_vlan_eth_hdr' with type 'struct vlan_ethhdr *(const struct sk_buff *)'
   66 | static inline struct vlan_ethhdr *skb_vlan_eth_hdr(const struct sk_buff *skb)
      |                                   ^~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/73swilkfww0vc50qwjwr97liqgf63nwv-linux-5.10.268-dev/lib/modules/5.10.268/source/scripts/Makefile.build:286: /build/batman-adv-2026.3/net/batman-adv/bat_algo.o] Error 1
make[3]: *** [/nix/store/73swilkfww0vc50qwjwr97liqgf63nwv-linux-5.10.268-dev/lib/modules/5.10.268/source/scripts/Makefile.build:503: /build/batman-adv-2026.3/net/batman-adv] Error 2
make[2]: *** [/nix/store/73swilkfww0vc50qwjwr97liqgf63nwv-linux-5.10.268-dev/lib/modules/5.10.268/source/Makefile:1853: /build/batman-adv-2026.3] Error 2
make[1]: *** [/nix/store/73swilkfww0vc50qwjwr97liqgf63nwv-linux-5.10.268-dev/lib/modules/5.10.268/source/Makefile:192: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/73swilkfww0vc50qwjwr97liqgf63nwv-linux-5.10.268-dev/lib/modules/5.10.268/build'
```
