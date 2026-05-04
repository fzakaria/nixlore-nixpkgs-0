From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] darwin.network_cmds: switch to using xnuHeaders
Date: Mon, 04 May 2026 09:23:14 +0000
Message-ID: <516396.patch.b6a4b2a1fbbb@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/b6a4b2a1fbbbc5082c1ab235452d83e0c02c995d
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ne/network_cmds/package.nix       | 419 ++++--------------
 1 file changed, 89 insertions(+), 330 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
index 0c0f908b5af0..3421a7a3e901 100644
--- a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
@@ -8,6 +8,7 @@
   sourceRelease,
   stdenvNoCC,
   unifdef,
+  xnuHeaders,
 }:
 
 let
@@ -27,355 +28,127 @@ let
       #   the required headers can conflict with system-related headers and require many, many more headers be copied.
 
       install -D -t "$out/include" \
-        '${xnu}/osfmk/kern/cs_blobs.h'
+        '${xnuHeaders}/include/kern/cs_blobs.h'
 
       install -D -t "$out/include/firehose" \
         '${xnu}/libkern/firehose/firehose_types_private.h' \
         '${xnu}/libkern/firehose/tracepoint_private.h'
 
-      for dir in arm i386 machine; do
+      for dir in arm i386 kern machine; do
         mkdir -p "$out/include/$dir"
-        for file in '${xnu}/osfmk/'$dir/*; do
+        for file in '${xnuHeaders}/include/'$dir/*; do
           name=$(basename "$file")
           # Skip copying `endian.h` because it conflicts with the SDK, breaking the build on x86_64-darwin.
           test "$name" != endian.h && cp -r "$file" "$out/include/$dir/$name"
         done
       done
 
-      install -D -t "$out/include/net" \
-        '${xnu}/bsd/net/droptap.h' \
-        '${xnu}/bsd/net/if_bond_internal.h' \
-        '${xnu}/bsd/net/if_bond_var.h' \
-        '${xnu}/bsd/net/if_fake_var.h' \
-        '${xnu}/bsd/net/if_mib_private.h' \
-        '${xnu}/bsd/net/if_var_private.h' \
-        '${xnu}/bsd/net/if_vlan_var.h' \
-        '${xnu}/bsd/net/lacp.h' \
-        '${xnu}/bsd/net/net_perf.h'
-      mkdir -p "$out/include/net/classq" "$out/include/net/pktsched"
-
-      cat <<EOF > "$out/include/net/bpf.h"
-      #pragma once
-      #include_next <net/bpf.h>
-      #include <net/if.h>
-      $(sed -n \
-        -e '/^#define BPF_D_/p' \
-        -e '/^struct xbpf_d\s*{/,/^};/p' \
-        '${xnu}/bsd/net/bpf.h')
-      EOF
-
-      # IFNET constants are defined as enums, so they have to be pre-processed and grepped from the file.
-      cat <<EOF > "$out/include/net/if.h"
-      #pragma once
-      #include <uuid/uuid.h>
-      $(sed \
-        -e 's/^\s*\(IFNET_[^=]*\)=\s*\([^,]*\),*/#define \1\2/' \
-        '${xnu}/bsd/net/if_private.h' | grep '^#define IFNET_')
-      #include_next <net/if.h>
-      #include <netinet/in.h>
-      typedef void* ifnet_t;
-      #define ifreq ifreq_private
-      $(sed -n \
-        -e '/^#define IFEF_TXSTART/p' \
-        -e '/^#define IFLPRF/p' \
-        -e '/^#define IFNAMSIZ\s/p' \
-        -e '/^#define IFRLOGF/p' \
-        -e '/^#define IFRTYPE/p' \
-        -e '/^#define IF_DESCSIZE\s/p' \
-        -e '/^#define IF_NAMESIZE\s/p' \
-        -e '/^#define NAT64_MAX_NUM_PREFIXES\s/p' \
-        -e '/^#define ifr_fastlane_capable\s/p' \
-        -e '/^#define ifr_fastlane_enabled\s/p' \
-        -e '/^#define ifr_qosmarking_enabled\s/p' \
-        -e '/^#define ifr_qosmarking_mode\s/p' \
-        -e '/^struct if_agentidsreq\s*{/,/^};/p' \
-        -e '/^struct if_clat46req\s*{/,/^};/p' \
-        -e '/^struct if_descreq\s*{/,/^};/p' \
-        -e '/^struct if_ipv6_address\s*{/,/^};/p' \
-        -e '/^struct if_linkparamsreq\s*{/,/^};/p' \
-        -e '/^struct if_qstatsreq\s*{/,/^};/p' \
-        -e '/^struct if_nat64req\s*{/,/^};/p' \
-        -e '/^struct if_nexusreq\s*{/,/^};/p' \
-        -e '/^struct if_throttlereq\s*{/,/^};/p' \
-        -e '/^struct ipv6_prefix\s*{/,/^};/p' \
-        -e '/^struct  ifreq\s*{/,/^};/p' \
-        '${xnu}/bsd/net/if_private.h')
-      #undef ifreq
-      EOF
+      unifdef -x 1 -DKERNEL_PRIVATE -o "$out/include/arm/locks.h" '${xnu}/osfmk/arm/locks.h'
+      unifdef -x 1 -DKERNEL_PRIVATE -o "$out/include/i386/locks.h" '${xnu}/osfmk/i386/locks.h'
 
-      cat <<EOF > "$out/include/net/content_filter.h"
-      #pragma once
-      #include <uuid/uuid.h>
-      #include <net/content_filter_impl.h>
-      EOF
+      install -D -t "$out/include/net" \
+        '${xnuHeaders}/include/net/bpf.h' \
+        '${xnuHeaders}/include/net/bpf_private.h' \
+        '${xnuHeaders}/include/net/content_filter.h' \
+        '${xnuHeaders}/include/net/droptap.h' \
+        '${xnuHeaders}/include/net/if.h' \
+        '${xnuHeaders}/include/net/if_bond_internal.h' \
+        '${xnuHeaders}/include/net/if_bond_var.h' \
+        '${xnuHeaders}/include/net/if_bridgevar.h' \
+        '${xnuHeaders}/include/net/if_fake_var.h' \
+        '${xnuHeaders}/include/net/if_llreach.h' \
+        '${xnuHeaders}/include/net/if_mib.h' \
+        '${xnuHeaders}/include/net/if_mib_private.h' \
+        '${xnuHeaders}/include/net/if_ports_used.h' \
+        '${xnuHeaders}/include/net/if_private.h' \
+        '${xnuHeaders}/include/net/if_var_private.h' \
+        '${xnuHeaders}/include/net/if_vlan_var.h' \
+        '${xnuHeaders}/include/net/lacp.h' \
+        '${xnuHeaders}/include/net/net_api_stats.h' \
+        '${xnuHeaders}/include/net/net_perf.h' \
+        '${xnuHeaders}/include/net/network_agent.h' \
+        '${xnuHeaders}/include/net/ntstat.h' \
+        '${xnuHeaders}/include/net/packet_mangler.h' \
+        '${xnuHeaders}/include/net/pktap.h' \
+        '${xnuHeaders}/include/net/radix.h' \
+        '${xnuHeaders}/include/net/route.h' \
+        '${xnuHeaders}/include/net/route_private.h'
+
+      install -D -t "$out/include/net/classq" \
+        '${xnuHeaders}/include/net/classq/classq.h' \
+        '${xnuHeaders}/include/net/classq/if_classq.h'
+
+      install -D -t "$out/include/net/pktsched" \
+        '${xnuHeaders}/include/net/pktsched/pktsched.h' \
+        '${xnuHeaders}/include/net/pktsched/pktsched_fq_codel.h'
 
       cat <<EOF > "$out/include/net/if_var.h"
       #pragma once
       #include <net/if_var_private.h>
+      /* These aren’t defined in the headers in the XNU source */
       #define IF_NETEM_MODEL_IOD 2
       #define IF_NETEM_MODEL_FPD 3
-      #include_next <net/if_var.h>
+      #include <${xnuHeaders}/include/net/if_var.h>
       EOF
 
-      cat <<EOF > "$out/include/net/route.h"
-      #pragma once
-      #include_next <net/route.h>
-      $(sed -n \
-        -e '/^#define RTM_/p' \
-        -e '/^struct rt_msghdr_ext\s*{/,/^};/p' \
-        -e '/^struct rt_reach_info\s*{/,/^};/p' \
-        -e '/^struct rtstat_64\s*{/,/^};/p' \
-        '${xnu}/bsd/net/route_private.h')
-      EOF
-      ln -s "$out/include/net/route.h" "$out/include/net/route_private.h"
-
       install -D -t "$out/include/netinet" \
-        '${xnu}/bsd/netinet/icmp6.h' \
-        '${xnu}/bsd/netinet/ip_flowid.h'
-
-      cat <<EOF > "$out/include/netinet/in.h"
-      #pragma once
-      #include_next <netinet/in.h>
-      $(sed -n \
-        -e '/^#define _DSCP/p' \
-        -e '/^#define IP_NO/p' \
-        -e '/^union sockaddr_in_4_6\s*{/,/^};/p' \
-        '${xnu}/bsd/netinet/in_private.h')
-      #include <uuid/uuid.h>
-      EOF
-
-      cat <<EOF > "$out/include/netinet/tcp.h"
-      #pragma once
-      $(sed -n \
-        -e '/^struct tcp_info\s*{/,/^};/p' \
-        -e '/^struct tcp_conn_status\s*{/,/^};/p' \
-        -e '/^typedef struct conninfo_tcp\s*{/,/} conninfo_tcp_t;/p' \
-        '${xnu}/bsd/netinet/tcp_private.h')
-      #include_next <netinet/tcp.h>
-      EOF
+        '${xnuHeaders}/include/netinet/icmp6.h' \
+        '${xnuHeaders}/include/netinet/igmp_var.h' \
+        '${xnuHeaders}/include/netinet/in.h' \
+        '${xnuHeaders}/include/netinet/in_pcb.h' \
+        '${xnuHeaders}/include/netinet/in_private.h' \
+        '${xnuHeaders}/include/netinet/in_stat.h' \
+        '${xnuHeaders}/include/netinet/ip_dummynet.h' \
+        '${xnuHeaders}/include/netinet/ip_flowid.h' \
+        '${xnuHeaders}/include/netinet/mptcp_var.h' \
+        '${xnuHeaders}/include/netinet/tcp.h' \
+        '${xnuHeaders}/include/netinet/tcp_private.h' \
+        '${xnuHeaders}/include/netinet/tcp_var.h' \
+        '${xnuHeaders}/include/netinet/udp_var.h'
 
       install -D -t "$out/include/netinet6" \
-        '${xnu}/bsd/netinet6/in6_pcb.h' \
-        '${xnu}/bsd/netinet6/ip6_var.h'
-
-      cat <<EOF > "$out/include/netinet6/in6.h"
-      #pragma once
-      $(sed -n \
-        -e '/^#define IPV6_/p' \
-        '${xnu}/bsd/netinet6/in6_private.h')
-      #include_next <netinet6/in6.h>
-      EOF
-
-      cat <<EOF > "$out/include/netinet6/in6_var.h"
-      #pragma once
-      $(sed -n \
-        -e '/^#define IN6_CGA/p' \
-        -e '/^#define SIOCSETROUTERMODE_IN6\s/p' \
-        -e '/^struct in6_cga_modifier\s*{/,/^};/p' \
-        -e '/^struct in6_cga_nodecfg\s*{/,/^};/p' \
-        -e '/^struct in6_cga_prepare\s*{/,/^};/p' \
-        '${xnu}/bsd/netinet6/in6_var.h')
-      #include_next <netinet6/in6_var.h>
-      EOF
+        '${xnuHeaders}/include/netinet6/in6.h' \
+        '${xnuHeaders}/include/netinet6/in6_private.h' \
+        '${xnuHeaders}/include/netinet6/in6_var.h' \
+        '${xnuHeaders}/include/netinet6/in6_pcb.h' \
+        '${xnuHeaders}/include/netinet6/ip6_var.h' \
+        '${xnuHeaders}/include/netinet6/mld6_var.h'
 
       mkdir -p "$out/include/netinet6"
       cat <<EOF > "$out/include/netinet6/nd6.h"
       #pragma once
-      $(sed -n \
-        -e '/^#define ND6_IFF/p' \
-        '${xnu}/bsd/netinet6/nd6.h')
-      #include_next <netinet6/nd6.h>
+      #include <net/if_dl.h> /* The private nd6.h depends on sockaddr_dl but fails to include if_dl.h. */
+      #include <${xnuHeaders}/include/netinet6/nd6.h>
       EOF
 
       install -D -t "$out/include/os" \
-        '${xnu}/libkern/os/atomic_private.h' \
-        '${xnu}/libkern/os/atomic_private_arch.h' \
-        '${xnu}/libkern/os/atomic_private_impl.h' \
+        '${xnuHeaders}/Library/Frameworks/Kernel.framework/PrivateHeaders/os/atomic_private.h' \
+        '${xnuHeaders}/Library/Frameworks/Kernel.framework/PrivateHeaders/os/atomic_private_arch.h' \
+        '${xnuHeaders}/Library/Frameworks/Kernel.framework/PrivateHeaders/os/atomic_private_impl.h' \
         '${xnu}/libkern/os/log_private.h'
 
-      declare -a privateHeaders=(
-        net/classq/classq.h
-        net/classq/if_classq.h
-        net/if_bridgevar.h
-        net/if_llreach.h
-        net/if_mib.h
-        net/if_ports_used.h
-        net/net_api_stats.h
-        net/network_agent.h
-        net/ntstat.h
-        net/packet_mangler.h
-        net/pktap.h
-        net/pktsched/pktsched.h
-        net/pktsched/pktsched_fq_codel.h
-        net/radix.h
-        netinet/igmp_var.h
-        netinet/in_pcb.h
-        netinet/in_stat.h
-        netinet/ip_dummynet.h
-        netinet/mptcp_var.h
-        netinet/tcp_var.h
-        netinet6/mld6_var.h
-        sys/mbuf.h
-      )
-
-      mkdir -p "$out/include/sys"
-
-      for header in "''${privateHeaders[@]}"; do
-        unifdef -x 1 -DPRIVATE -o "$out/include/$header" '${xnu}/bsd/'$header
-      done
-      unifdef -x 1 -DPRIVATE -o "$out/include/net/content_filter_impl.h" '${xnu}/bsd/net/content_filter.h'
-
-      cat <<EOF > "$out/include/sys/kern_control.h"
-      #pragma once
-      $(sed -n \
-        -e '/^#define MAX_KCTL_NAME\s/p' \
-        -e '/^struct kctlstat\s*{/,/^};/p' \
-        -e '/^struct xkctl_reg\s*{/,/^};/p' \
-        -e '/^struct xkctlpcb\s*{/,/^};/p' \
-        '${xnu}/bsd/sys/kern_control.h')
-      #include_next <sys/kern_control.h>
-      EOF
-
-      cat <<EOF > "$out/include/sys/kern_event.h"
-      #pragma once
-      $(sed -n \
-        -e '/^struct kevtstat\s*{/,/^};/p' \
-        -e '/^struct xkevtpcb\s*{/,/^};/p' \
-        '${xnu}/bsd/sys/kern_event.h')
-      #include_next <sys/kern_event.h>
-      EOF
-
-      cat <<EOF > "$out/include/sys/socket.h"
-      #pragma once
-      #include <sys/param.h>
-      #include <sys/_types/_socklen_t.h>
-      $(sed -n \
-        -e '/^typedef.*sae_associd_t/p' \
-        -e '/^typedef.*sae_connid_t/p' \
-        '${xnu}/bsd/sys/socket.h')
-      $(sed -n \
-        -e '/^#define AF_MULTIPATH\s/p' \
-        -e '/^#define CIAUX_TCP\s/p' \
-        -e '/^#define NET_RT_/p' \
-        -e '/^#define SO_RECV/p' \
-        -e '/^#define SO_TRAFFIC_CLASS\s/,/^#define SO_TC_MAX/p' \
-        -e '/^struct so_aidreq\s*{/,/^};/p' \
-        -e '/^struct so_cidreq\s*{/,/^};/p' \
-        -e '/^struct so_cinforeq\s*{/,/^};/p' \
-        -e '/^struct so_cordreq\s*{/,/^};/p' \
-        '${xnu}/bsd/sys/socket_private.h')
-      #include_next <sys/socket.h>
-      EOF
-
-      cat <<EOF > "$out/include/sys/socketvar.h"
-      #pragma once
-      $(sed -n \
-        -e '/^#define SO_STATS_/p' \
-        -e '/^#define SO_TC_STATS_MAX\s/p' \
-        -e '/^#define XSO_/p' \
-        -e '/^struct data_stats\s*{/,/^};/p' \
-        -e '/^struct soextbkidlestat\s*{/,/^};/p' \
-        -e '/^struct  xsocket_n\s*{/,/^};/p' \
-        -e '/^struct xsockbuf_n\s*{/,/^};/p' \
-        -e '/^struct xsockstat_n\s*{/,/^};/p' \
-        -e '/^typedef.*so_gen_t;/p' \
-        '${xnu}/bsd/sys/socketvar.h')
-      #include_next <sys/socketvar.h>
-      EOF
-
-      cat <<EOF > "$out/include/sys/sockio.h"
-      #pragma once
-      #define ifreq ifreq_private
-      $(sed -n \
-        -e '/^#define SIOCGASSOCIDS\s/p' \
-        -e '/^#define SIOCGCONNIDS\s/p' \
-        -e '/^#define SIOCGCONNINFO\s/p' \
-        -e '/^#define SIOCGIFAGENTDATA\s/p' \
-        -e '/^#define SIOCGIFAGENTIDS\s/p' \
-        -e '/^#define SIOCGIFCLAT46ADDR\s/p' \
-        -e '/^#define SIOCGIFCONSTRAINED\s/p' \
-        -e '/^#define SIOCGIFDELEGATE\s/p' \
-        -e '/^#define SIOCGIFDESC\s/p' \
-        -e '/^#define SIOCGIFEFLAGS\s/p' \
-        -e '/^#define SIOCGIFGENERATIONID\s/p' \
-        -e '/^#define SIOCGIFGETRTREFCNT\s/p' \
-        -e '/^#define SIOCGIFINTERFACESTATE\s/p' \
-        -e '/^#define SIOCGIFLINKPARAMS\s/p' \
-        -e '/^#define SIOCGIFLINKQUALITYMETRIC\s/p' \
-        -e '/^#define SIOCGIFLOG\s/p' \
-        -e '/^#define SIOCGIFLOWPOWER\s/p' \
-        -e '/^#define SIOCGIFMPKLOG\s/p' \
-        -e '/^#define SIOCGIFNAT64PREFIX\s/p' \
-        -e '/^#define SIOCGIFNEXUS\s/p' \
-        -e '/^#define SIOCGIFQUEUESTATS\s/p' \
-        -e '/^#define SIOCGIFTHROTTLE\s/p' \
-        -e '/^#define SIOCGIFTIMESTAMPENABLED\s/p' \
-        -e '/^#define SIOCGIFTYPE\s/p' \
-        -e '/^#define SIOCGIFXFLAGS\s/p' \
-        -e '/^#define SIOCGQOSMARKINGENABLED\s/p' \
-        -e '/^#define SIOCGQOSMARKINGMODE\s/p' \
-        -e '/^#define SIOCGSTARTDELAY\s/p' \
-        -e '/^#define SIOCSECNMODE\s/p' \
-        -e '/^#define SIOCSETROUTERMODE\s/p' \
-        -e '/^#define SIOCSFASTLANECAPABLE\s/p' \
-        -e '/^#define SIOCSFASTLEENABLED\s/p' \
-        -e '/^#define SIOCSIF2KCL\s/p' \
-        -e '/^#define SIOCSIFCONSTRAINED\s/p' \
-        -e '/^#define SIOCSIFDESC\s/p' \
-        -e '/^#define SIOCSIFDISABLEINPUT\s/p' \
-        -e '/^#define SIOCSIFDISABLEOUTPUT\s/p' \
-        -e '/^#define SIOCSIFEXPENSIVE\s/p' \
-        -e '/^#define SIOCSIFINTERFACESTATE\s/p' \
-        -e '/^#define SIOCSIFLINKPARAMS\s/p' \
-        -e '/^#define SIOCSIFLOG\s/p' \
-        -e '/^#define SIOCSIFLOWPOWER\s/p' \
-        -e '/^#define SIOCSIFMARKWAKEPKT\s/p' \
-        -e '/^#define SIOCSIFMPKLOG\s/p' \
-        -e '/^#define SIOCSIFNOACKPRIO\s/p' \
-        -e '/^#define SIOCSIFNOTRAFFICSHAPING\s/p' \
-        -e '/^#define SIOCSIFPROBECONNECTIVITY\s/p' \
-        -e '/^#define SIOCSIFSUBFAMILY\s/p' \
-        -e '/^#define SIOCSIFTHROTTLE\s/p' \
-        -e '/^#define SIOCSIFTIMESTAMPDISABLE\s/p' \
-        -e '/^#define SIOCSIFTIMESTAMPENABLE\s/p' \
-        -e '/^#define SIOCSQOSMARKINGENABLED\s/p' \
-        -e '/^#define SIOCSQOSMARKINGMODE\s/p' \
-        '${xnu}/bsd/sys/sockio_private.h')
-      #undef ifreq
-      #include_next <sys/sockio.h>
-      EOF
-      ln -s "$out/include/sys/sockio.h" "$out/include/sys/sockio_private.h"
-
-      cat <<EOF > "$out/include/sys/sys_domain.h"
-      #pragma once
-      $(sed -n \
-        -e '/^#define AF_SYS/p' \
-        -e '/^#define SYSPROTO/p' \
-        -e '/^struct  xsystmgen\s*{/,/^};/p' \
-        '${xnu}/bsd/sys/sys_domain.h')
-      #include_next <sys/sys_domain.h>
-      EOF
-
-      cat <<EOF > "$out/include/sys/syslimits.h"
-      #pragma once
-      $(grep '^#define LINE_MAX\s' '${xnu}/bsd/sys/syslimits.h')
-      #include_next <sys/syslimits.h>
-      EOF
-
-      cat <<EOF > "$out/include/sys/unpcb.h"
-      #pragma once
-      #include_next <sys/unpcb.h>
-      #define KERNEL
-      #ifdef KERNEL
-      $(sed -n \
-        -e '/^struct  unpcb_compat\s*{/,/^};/p' \
-        '${xnu}/bsd/sys/unpcb.h')
-      #undef KERNEL
-      $(sed -n \
-        -e '/^#define xu_addr/p' \
-        -e '/^struct  *xunpcb\(64\|_n\)_list_entry\s*{/,/^};/p' \
-        -e '/^struct  *xunpcb\(64\|_n\)\s*{/,/^};/p' \
-        '${xnu}/bsd/sys/unpcb.h')
+      install -D -t "$out/include/skywalk" \
+        '${xnuHeaders}/include/skywalk/os_channel.h' \
+        '${xnuHeaders}/include/skywalk/os_channel_event.h' \
+        '${xnuHeaders}/include/skywalk/os_nexus.h' \
+        '${xnuHeaders}/include/skywalk/os_packet.h'
+
+      install -D -t "$out/include/sys" \
+        '${xnuHeaders}/include/sys/kern_control.h' \
+        '${xnuHeaders}/include/sys/kern_control_private.h' \
+        '${xnuHeaders}/include/sys/kern_event.h' \
+        '${xnuHeaders}/include/sys/kern_event_private.h' \
+        '${xnuHeaders}/include/sys/mbuf.h' \
+        '${xnuHeaders}/include/sys/socket.h' \
+        '${xnuHeaders}/include/sys/socket_private.h' \
+        '${xnuHeaders}/include/sys/socketvar.h' \
+        '${xnuHeaders}/include/sys/sockio.h' \
+        '${xnuHeaders}/include/sys/sockio_private.h' \
+        '${xnuHeaders}/include/sys/sys_domain.h' \
+        '${xnuHeaders}/include/sys/sys_domain_private.h' \
+        '${xnuHeaders}/include/sys/syslimits.h' \
+        '${xnuHeaders}/include/sys/unpcb.h' \
+        '${xnuHeaders}/include/sys/vsock_private.h'
     '';
   };
 in
@@ -398,20 +171,6 @@ mkAppleDerivation {
   postPatch = ''
     # Fix invalid pointer conversion error from trying to pass `NULL` to a `size_t`.
     substituteInPlace ndp.tproj/ndp.c --replace-fail 'NULL, NULL);' 'NULL, 0);'
-
-    # Use private struct ifreq instead of the one defined in the system header.
-    substituteInPlace ifconfig.tproj/ifconfig.c \
-      --replace-fail $'struct\tifreq' 'struct ifreq' \
-      --replace-fail 'struct ifreq' 'struct ifreq_private'
-
-    substituteInPlace ifconfig.tproj/ifvlan.c \
-      --replace-fail 'struct ifreq' 'struct ifreq_private'
-
-    substituteInPlace ifconfig.tproj/ifconfig.h \
-      --replace-fail 'struct ifreq' 'struct ifreq_private'
-
-    substituteInPlace netstat.tproj/if.c \
-      --replace-fail 'struct ifreq' 'struct ifreq_private'
   '';
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
