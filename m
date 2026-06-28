From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dpdk: 25.07 -> 26.03
Date: Sun, 28 Jun 2026 20:52:22 +0000
Message-ID: <534604.c4827359760@nixpkgs.nixlore.dev>
In-Reply-To: <534604@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604#issuecomment-4827359760
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534604`
Commit: `5c51a104a991371bafd6b97b9fa96d0860123f87`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- odp-dpdk (linuxPackages.odp-dpdk)

  :white_check_mark: 5 packages built:

- dpdk (linuxKernel.packages.linux_5_10.dpdk, linuxKernel.packages.linux_5_15.dpdk, linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_0.dpdk, linuxKernel.packages.linux_7_1.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- pktgen (linuxPackages.pktgen)
- openvswitch-dpdk
- spdk
- vpp

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- dpdk (linuxKernel.packages.linux_5_10.dpdk, linuxKernel.packages.linux_5_15.dpdk, linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_0.dpdk, linuxKernel.packages.linux_7_1.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- pktgen (linuxPackages.pktgen)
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
