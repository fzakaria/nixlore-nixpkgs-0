From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dpdk: 25.07 -> 26.03
Date: Sun, 28 Jun 2026 16:35:11 +0000
Message-ID: <534604.c4826720100@nixpkgs.nixlore.dev>
In-Reply-To: <534604@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604#issuecomment-4826720100
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534604`
Commit: `fce2fb54e886ec3e99c145dafc703c34d3c62718`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)

  :white_check_mark: 4 packages built:

- dpdk (linuxKernel.packages.linux_5_10.dpdk, linuxKernel.packages.linux_5_15.dpdk, linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_0.dpdk, linuxKernel.packages.linux_7_1.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- openvswitch-dpdk
- spdk
- vpp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pktgen (linuxPackages.pktgen)

  :white_check_mark: 3 packages built:

- dpdk (linuxKernel.packages.linux_5_10.dpdk, linuxKernel.packages.linux_5_15.dpdk, linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_0.dpdk, linuxKernel.packages.linux_7_1.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- openvswitch-dpdk
- vpp

---

odp-dpdk
<pre> 1608 |         if (odp_unlikely(index &gt; RTE_ETHDEV_QUEUE_STAT_CNTRS - 1)) {
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~
../../include/odp/api/spec/hints.h:64:45: note: in definition of macro &#x27;odp_unlikely&#x27;
   64 | #define odp_unlikely(x) __builtin_expect(!!(x), 0)
      |                                             ^
odp_packet_dpdk.c:1622:43: error: &#x27;struct rte_eth_stats&#x27; has no member named &#x27;q_opackets&#x27;; did you mean &#x27;opackets&#x27;?
 1622 |         pktout_stats-&gt;packets = rte_stats.q_opackets[index];
      |                                           ^~~~~~~~~~
      |                                           opackets
odp_packet_dpdk.c:1623:42: error: &#x27;struct rte_eth_stats&#x27; has no member named &#x27;q_obytes&#x27;; did you mean &#x27;obytes&#x27;?
 1623 |         pktout_stats-&gt;octets = rte_stats.q_obytes[index];
      |                                          ^~~~~~~~
      |                                          obytes
cc1: all warnings being treated as errors
make[2]: *** [Makefile:2009: odp_packet_dpdk.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/source/platform/linux-dpdk&#x27;
make[1]: *** [Makefile:1541: all] Error 2
make[1]: Leaving directory &#x27;/build/source/platform/linux-dpdk&#x27;
make: *** [Makefile:622: all-recursive] Error 1</pre>

pktgen
<pre>../app/pktgen-port-cfg.h:182:19: error: &#x27;RTE_ETHDEV_QUEUE_STAT_CNTRS&#x27; undeclared here (not in a function)
  182 |     uint64_t qcnt[RTE_ETHDEV_QUEUE_STAT_CNTRS];
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
[51/64] Compiling C object lib/vec/libvec.a.p/vec.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[52/64] Compiling C object lib/utils/libutils.a.p/_atoip.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[53/64] Compiling C object lib/cli/libcli.a.p/cli_map.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[54/64] Compiling C object lib/plugin/libplugin.a.p/plugin.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[55/64] Compiling C object lib/cli/libcli.a.p/cli_cmds.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[56/64] Compiling C object lib/cli/libcli.a.p/cli_vt100.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[57/64] Compiling C object lib/common/libcommon.a.p/pg_strings.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[58/64] Compiling C object lib/cli/libcli.a.p/cli.c.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
ninja: build stopped: subcommand failed.</pre>

---

pktgen
<pre>      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
[46/64] Compiling C object lib/cli/libcli.a.p/cli_vt100.c.o
[47/64] Compiling C object app/pktgen.p/pktgen-ipv6.c.o
FAILED: [code=1] app/pktgen.p/pktgen-ipv6.c.o
gcc -Iapp/pktgen.p -Iapp -I../app -Ilib/common -I../lib/common -Ilib/utils -I../lib/utils -Ilib/vec -I../lib/vec -Ilib/plugin -I../lib/plugin -Ilib/cli -I../lib/cli -Ilib/lua -I../lib/lua -Ilib/hmap -I../lib/hmap -I/nix/store/rbn0cagy3qag3wf2b0znrfsp5yyxpwlg-dpdk-26.03/include -I/nix/store/5dgdwbhk6xpgw7029f54jkvc8vqb75hz-libbsd-0.12.2-dev/include -I/nix/store/k1pqzxvy1bwnmlb2lzwk7w8axrgsrmhq-numactl-2.0.18-dev/include -I/nix/store/axvf8cniqywchwm1lhckmik7qnq98c0y-libpcap-1.10.6/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -Werror -DALLOW_EXPERIMENTAL_API -D_GNU_SOURCE -Wno-pedantic -Wno-format-truncation -pthread -include rte_config.h -march=armv8-a+crc -moutline-atomics &#x27;-D__PROJECT_VERSION=&quot;24.10.3&quot;&#x27; -MD -MQ app/pktgen.p/pktgen-ipv6.c.o -MF app/pktgen.p/pktgen-ipv6.c.o.d -o app/pktgen.p/pktgen-ipv6.c.o -c ../app/pktgen-ipv6.c
In file included from ../app/pktgen.h:88,
                 from ../app/pktgen-ipv6.c:12:
../app/pktgen-port-cfg.h:182:19: error: &#x27;RTE_ETHDEV_QUEUE_STAT_CNTRS&#x27; undeclared here (not in a function)
  182 |     uint64_t qcnt[RTE_ETHDEV_QUEUE_STAT_CNTRS];
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
[48/64] Compiling C object app/pktgen.p/pktgen-latency.c.o
FAILED: [code=1] app/pktgen.p/pktgen-latency.c.o
gcc -Iapp/pktgen.p -Iapp -I../app -Ilib/common -I../lib/common -Ilib/utils -I../lib/utils -Ilib/vec -I../lib/vec -Ilib/plugin -I../lib/plugin -Ilib/cli -I../lib/cli -Ilib/lua -I../lib/lua -Ilib/hmap -I../lib/hmap -I/nix/store/rbn0cagy3qag3wf2b0znrfsp5yyxpwlg-dpdk-26.03/include -I/nix/store/5dgdwbhk6xpgw7029f54jkvc8vqb75hz-libbsd-0.12.2-dev/include -I/nix/store/k1pqzxvy1bwnmlb2lzwk7w8axrgsrmhq-numactl-2.0.18-dev/include -I/nix/store/axvf8cniqywchwm1lhckmik7qnq98c0y-libpcap-1.10.6/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -Werror -DALLOW_EXPERIMENTAL_API -D_GNU_SOURCE -Wno-pedantic -Wno-format-truncation -pthread -include rte_config.h -march=armv8-a+crc -moutline-atomics &#x27;-D__PROJECT_VERSION=&quot;24.10.3&quot;&#x27; -MD -MQ app/pktgen.p/pktgen-latency.c.o -MF app/pktgen.p/pktgen-latency.c.o.d -o app/pktgen.p/pktgen-latency.c.o -c ../app/pktgen-latency.c
In file included from ../app/pktgen.h:88,
                 from ../app/pktgen-cmds.h:16,
                 from ../app/pktgen-latency.c:13:
../app/pktgen-port-cfg.h:182:19: error: &#x27;RTE_ETHDEV_QUEUE_STAT_CNTRS&#x27; undeclared here (not in a function)
  182 |     uint64_t qcnt[RTE_ETHDEV_QUEUE_STAT_CNTRS];
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>
