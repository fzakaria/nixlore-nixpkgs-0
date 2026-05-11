From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetCIDRLite: 0.23 -> 0.24
Date: Mon, 11 May 2026 18:22:11 +0000
Message-ID: <518896.r4266264732@nixpkgs.nixlore.dev>
In-Reply-To: <518896@nixpkgs.nixlore.dev>
References: <518896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518896#pullrequestreview-4266264732
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Build failures spotted by nixpkgs-review are pre-existing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518896`
Commit: `a20dac89cead4567f308822d05390ac7407a738f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- perlPackages.NetPatricia (perl5Packages.NetPatricia)
- perlPackages.NetPatricia.devdoc (perl5Packages.NetPatricia.devdoc)

  :white_check_mark: 9 packages built:

- almanah
- evolution
- evolution-ews
- evolution.man
- evolutionWithPlugins
- perlPackages.NetCIDRLite (perl5Packages.NetCIDRLite)
- perlPackages.NetCIDRLite.devdoc (perl5Packages.NetCIDRLite.devdoc)
- spamassassin
- spamassassin.devdoc

---

Error logs: `x86_64-linux`

perlPackages.NetPatricia
<pre>build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
cp Patricia.pm blib/lib/Net/Patricia.pm
cd libpatricia &amp;&amp; make LIBPERL_A=&quot;libperl.a&quot; LINKTYPE=&quot;dynamic&quot; OPTIMIZE=&quot;-O2&quot; PREFIX=&quot;/nix/store/bkrln2whfm4wlabwkviyra4qkf2inaax-perl5.42.0-Net-Patricia-1.22&quot; PASTHRU_DEFINE=&#x27; &#x27; PASTHRU_INC=&#x27; &#x27;
make[1]: Entering directory &#x27;/build/Net-Patricia-1.22/libpatricia&#x27;
gcc -c   -D_REENTRANT -D_GNU_SOURCE -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -O2   -DVERSION=\&quot;\&quot; -DXS_VERSION=\&quot;\&quot; -fPIC &quot;-I/nix/store/xc6nj52vhg4ndmyxw7c5q6iqm8jzrwdm-perl-5.42.0/lib/perl5/5.42.0/x86_64-linux-thread-multi/CORE&quot;   patricia.c
patricia.c: In function &#x27;Clear_Patricia&#x27;:
patricia.c:381:21: error: too many arguments to function &#x27;func&#x27;; expected 0, have 1
  381 |                     func (Xrn-&gt;data);
      |                     ^~~~  ~~~~~~~~~
patricia.c: In function &#x27;patricia_process&#x27;:
patricia.c:428:9: error: too many arguments to function &#x27;func&#x27;; expected 0, have 2
  428 |         func (node-&gt;prefix, node-&gt;data);
      |         ^~~~  ~~~~~~~~~~~~
patricia.c: In function &#x27;patricia_walk_inorder&#x27;:
patricia.c:443:9: error: too many arguments to function &#x27;func&#x27;; expected 0, have 2
  443 |         func(node-&gt;prefix, node-&gt;data);
      |         ^~~~ ~~~~~~~~~~~~
make[1]: *** [Makefile:317: patricia.o] Error 1
make[1]: Leaving directory &#x27;/build/Net-Patricia-1.22/libpatricia&#x27;
make: *** [Makefile:1348: libpatricia/libpatricia.a] Error 2</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
