From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{18,19,20,21}.lld: initialize `Symbol` fields in the constructor
Date: Sun, 04 Oct 2026 02:28:58 +0000
Message-ID: <568680.c5975786919@nixpkgs.nixlore.dev>
In-Reply-To: <568680@nixpkgs.nixlore.dev>
References: <568680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568680#issuecomment-5975786919
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be related to the kernel compilation failure,

`Kernel (xanmod 7.2.9) + LLVM (21.1.8) + LTO`

```
net/ipv4/udp_tunnel.o: error: objtool: bad .discard.annotate_insn entry: 0 of type 8
make[4]: *** [../scripts/Makefile.build:509: net/ipv4/udp_tunnel.o] Error 255
make[4]: *** Deleting file 'net/ipv4/udp_tunnel.o'
make[4]: *** Waiting for unfinished jobs....
  CC [M]  net/ipv4/netfilter/ipt_ah.o
  CC [M]  net/netfilter/ipset/ip_set_hash_net.o
net/netfilter/nf_conntrack_h323.o: error: objtool: +0x23f: special: can't find orig instruction
make[4]: *** [../scripts/Makefile.build:509: net/netfilter/nf_conntrack_h323.o] Error 255
make[4]: *** Deleting file 'net/netfilter/nf_conntrack_h323.o'
make[4]: *** Waiting for unfinished jobs....
  CC [M]  net/ipv4/netfilter/ipt_rpfilter.o
  CC [M]  net/netfilter/ipset/ip_set_hash_netport.o
  CC [M]  net/ipv4/netfilter/ipt_ECN.o
  CC [M]  net/netfilter/ipset/ip_set_hash_netiface.o
  CC [M]  net/ipv4/netfilter/ipt_REJECT.o
net/netfilter/nf_nat.o: error: objtool: bad .discard.annotate_insn entry: 0 of type 8
make[4]: *** [../scripts/Makefile.build:509: net/netfilter/nf_nat.o] Error 255
make[4]: *** Deleting file 'net/netfilter/nf_nat.o'
  CC [M]  net/ipv4/netfilter/ipt_SYNPROXY.o
  CC [M]  net/netfilter/ipset/ip_set_hash_netnet.o
  CC [M]  net/ipv4/netfilter/arpt_mangle.o
  CC [M]  net/ipv4/netfilter/nf_dup_ipv4.o
  CC [M]  net/netfilter/ipset/ip_set_hash_netportnet.o
  CC [M]  net/netfilter/ipset/ip_set_list_set.o
net/netfilter/ipset/ip_set_hash_netiface.o: error: objtool: bad .discard.annotate_insn entry: 2 of type 8
make[5]: *** [../scripts/Makefile.build:289: net/netfilter/ipset/ip_set_hash_netiface.o] Error 255
make[5]: *** Deleting file 'net/netfilter/ipset/ip_set_hash_netiface.o'
make[5]: *** Waiting for unfinished jobs....
  CC [M]  net/ipv4/netfilter/nf_nat_snmp_basic.asn1.o
  CC [M]  net/ipv4/netfilter/nf_nat_snmp_basic_main.o
make[4]: *** [../scripts/Makefile.build:550: net/netfilter/ipset] Error 2
net/netfilter/nf_tables.o: error: objtool: +0x170: special: can't find orig instruction
make[4]: *** [../scripts/Makefile.build:509: net/netfilter/nf_tables.o] Error 255
make[4]: *** Deleting file 'net/netfilter/nf_tables.o'
make[3]: *** [../scripts/Makefile.build:550: net/netfilter] Error 2
  CC [M]  kernel/kheaders.o
  LD [M]  net/ipv4/netfilter/nf_nat_snmp_basic.o
make[3]: *** [../scripts/Makefile.build:550: net/ipv4] Error 2
make[2]: *** [../scripts/Makefile.build:550: net] Error 2
make[1]: *** [/build/source/Makefile:2211: .] Error 2
make: *** [/build/source/Makefile:248: __sub-make] Error 2
```
