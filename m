From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: patch skb_zerocopy() to propagate the shared-frag marker
Date: Fri, 23 Oct 2026 16:30:53 +0000
Message-ID: <577937.patch.16d5794af258@nixpkgs.nixlore.dev>
In-Reply-To: <577937@nixpkgs.nixlore.dev>
References: <577937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577937/commits/16d5794af2580fa47713736c7a0f0205e7b9c6e6
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/kernel/patches.nix     |  12 ++
 .../skb-zerocopy-shared-frag-pre-7.3.patch    |  12 ++
 .../kernel/skb-zerocopy-shared-frag.patch     | 121 ++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  10 ++
 4 files changed, 155 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/skb-zerocopy-shared-frag-pre-7.3.patch
 create mode 100644 pkgs/os-specific/linux/kernel/skb-zerocopy-shared-frag.patch

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 12cf001b6503..a347e074b9bf 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -32,4 +32,16 @@
     name = "c23-compat-libbpf";
     patch = ./C23-compat-6.1.patch;
   };
+
+  # https://lore.kernel.org/netdev/20261022104217.1852191-1-pointerliu@126.com/ (Cc stable, not yet in a release)
+  skb_zerocopy_shared_frag = {
+    name = "skb-zerocopy-shared-frag";
+    patch = ./skb-zerocopy-shared-frag.patch;
+  };
+
+  # Same fix, diff context adjusted for pre-7.3 codebase
+  skb_zerocopy_shared_frag_pre_7_3 = {
+    name = "skb-zerocopy-shared-frag-pre-7.3";
+    patch = ./skb-zerocopy-shared-frag-pre-7.3.patch;
+  };
 }
diff --git a/pkgs/os-specific/linux/kernel/skb-zerocopy-shared-frag-pre-7.3.patch b/pkgs/os-specific/linux/kernel/skb-zerocopy-shared-frag-pre-7.3.patch
new file mode 100644
index 000000000000..5fca3746da49
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/skb-zerocopy-shared-frag-pre-7.3.patch
@@ -0,0 +1,12 @@
+diff --git a/net/core/skbuff.c b/net/core/skbuff.c
+--- a/net/core/skbuff.c
++++ b/net/core/skbuff.c
+@@ -3883,6 +3883,8 @@ skb_zerocopy(struct sk_buff *to, struct sk_buff *from, int len, int hlen)
+ 	}
+ 	skb_shinfo(to)->nr_frags = j;
+ 
++	skb_shinfo(to)->flags |= skb_shinfo(from)->flags & SKBFL_SHARED_FRAG;
++
+ 	return 0;
+ }
+ EXPORT_SYMBOL_GPL(skb_zerocopy);
diff --git a/pkgs/os-specific/linux/kernel/skb-zerocopy-shared-frag.patch b/pkgs/os-specific/linux/kernel/skb-zerocopy-shared-frag.patch
new file mode 100644
index 000000000000..f34ef43974e7
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/skb-zerocopy-shared-frag.patch
@@ -0,0 +1,121 @@
+From mboxrd@z Thu Jan  1 00:00:00 1970
+Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
+ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
+	t=1792665822;
+	b=AME7gpsnGJtAMAyL1R0r1YpXOvP37lDEhk1xkl+p+3lDmbXr3p4CzRSoi5kR8+9VMm+9
+	 ai+AohdCHSpMQsPQwZxkeDPFHgduytTvpbCCiklXFPFuSoyDFGq7K32omkSw3Q24uEOgw
+	 Kb5OWbycZh3VUm1iCouUOMmgqIgn+glQwjdPuxHEDv+ZQrRbb4k/yQ+jQWQu0KeENPT5V
+	 PX7jZacQZY0TtHg5MNQRA/6XcW0tIZjq+aajOTOZ4vVaaiEBXGsujXYO7StIwqL/8k1vE
+	 L2o6MaD23oYrB/24OpHMFRcVnYGrA699co1TUhNHLy2hGwSWhA827m0aR6dO5Xq0p7Q==
+ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
+	a=rsa-sha256; c=relaxed/relaxed; t=1792665822;
+	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
+	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
+	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
+	bh=3/p5mS2UtaKK8ga0geIIBPHy7+y2uNkLHYXs3L170Jw=;
+	b=EV76sOhTxcAOhQBScZRtbXrqOss7f+RdGF+Tl/rmHggIzGK4EObbjxl8KQMIPu1OF1ib
+	 Ew53SIE3S7yh8TWIogrSLk29m8oeAVr4LqVMBfBMTnPTUPk8c686Us7EIzrpD0CC7k7aI
+	 VFLJlkrJUlj/lRF7UEul1OPgpdaL9OvvjqamcNb3x0w+59NEmmjYOAPbqYdMIOZywoGuI
+	 R0jo8pt2dToIrBH4sXkXmsAIDg4Ky1WFvZRYe3hYf0qCRC9kTQaegHqexkfihbL/BluPO
+	 h1cokfLCBf/Xs4Al+Sbrjuf+UXmBOYt/Tpyf8fgTUq7ocIR6WNCWW6B5DZI+htU/12Q==
+ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
+	dmarc=pass header.from=126.com;
+	spf=pass smtp.mailfrom=126.com;
+	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bLk+kYhO;
+	arc=none smtp.remote-ip=117.135.210.7
+Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
+	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
+	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
+	(No client certificate requested)
+	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27753606A31F
+	for <netdev@vger.kernel.org>; Thu, 22 Oct 2026 10:43:39 +0000 (UTC)
+DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27753606A31F
+Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
+Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
+Authentication-Results: smtp.subspace.kernel.org;
+	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bLk+kYhO
+DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
+	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=3/
+	p5mS2UtaKK8ga0geIIBPHy7+y2uNkLHYXs3L170Jw=; b=bLk+kYhO6egvewS0L5
+	iwBmlDrSTfYDdcD+kcPESb9RoW102sovYjafjzIs6pXQP6OOD1RgWAR/XUEzOBhS
+	SY9HCqwikGkDUXbQ2Bjuy+HTMnh6jBj5Os2TzQWuhwLi/qUYZu38/1A6/9yo2euz
+	PfzdN1elJ8IExFm1m1hhAU09c=
+Received: from pbo.. (unknown [])
+	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXv8O76NlqORPxBg--.38234S2;
+	Thu, 22 Oct 2026 18:43:08 +0800 (CST)
+From: Zizhen Liu <pointerliu@126.com>
+To: netdev@vger.kernel.org
+Cc: davem@davemloft.net,
+	edumazet@kernel.org,
+	kuba@kernel.org,
+	pabeni@redhat.com,
+	horms@kernel.org,
+	Zizhen Liu <pointerliu@126.com>,
+	stable@kernel.org
+Subject: [PATCH v2 net] net: skbuff: propagate shared-frag marker in skb_zerocopy()
+Date: Thu, 22 Oct 2026 18:42:17 +0800
+Message-Id: <20261022104217.1852191-1-pointerliu@126.com>
+X-Mailer: git-send-email 2.34.1
+X-Mailing-List: netdev@vger.kernel.org
+List-Id: <netdev.vger.kernel.org>
+List-Post: <mailto:netdev@vger.kernel.org>
+List-Help: <mailto:netdev+help@vger.kernel.org>
+List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
+List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
+List-Owner: <mailto:netdev+owner@vger.kernel.org>
+Precedence: list
+MIME-Version: 1.0
+Content-Transfer-Encoding: 8bit
+X-CM-TRANSID:_____wDXv8O76NlqORPxBg--.38234S2
+X-Coremail-Antispam: 1Uf129KBjvJXoW7tr48tFW3KryftF4DtF48tFb_yoW8Ar18pr
+	s5KryUKrsrKr929rykJw4Igr1YyFs8JF4Y9FWFv3WrZ39IgrW0gr1xCr45ZFWUCrW2krW0
+	qF4jvryDur98WaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
+	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOTmfUUUUU=
+X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqxx6AmrZ6Ly00AAA3M
+
+skb_zerocopy() moves frag descriptors from @from into @to and takes a
+reference on each frag, but it does not copy skb_shinfo(from)->flags into
+skb_shinfo(to)->flags.  A destination skb holding the same page-cache
+backed frags as the source therefore reports skb_has_shared_frag() as
+false.
+
+That breaks the invariant relied on by later in-place writers.  ESP input
+checks skb_has_shared_frag() before deciding whether an uncloned
+nonlinear skb can skip skb_cow_data(); with the marker lost, an skb that
+skb_zerocopy() built for nfnetlink_queue or for an openvswitch upcall is
+decrypted in place, letting an unprivileged user write into the page
+cache of a root-owned read-only file.
+
+Propagate SKBFL_SHARED_FRAG when frag descriptors are copied, as done for
+the other frag-transfer helpers.
+
+Fixes: af2806f8f90a ("net: Export skb_zerocopy() to zerocopy from one skb to another")
+Fixes: f4c50a4034e6 ("xfrm: esp: avoid in-place decrypt on shared skb frags")
+Cc: stable@kernel.org
+Signed-off-by: Zizhen Liu <pointerliu@126.com>
+---
+
+v2:
+ - correct the first Fixes tag to af2806f8f90a, which introduced
+   skb_zerocopy(); the function did not exist when cef401de7be8 was merged.
+
+ net/core/skbuff.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/net/core/skbuff.c b/net/core/skbuff.c
+index 41beaf625..2bfabde31 100644
+--- a/net/core/skbuff.c
++++ b/net/core/skbuff.c
+@@ -3942,6 +3942,8 @@ skb_zerocopy(struct sk_buff *to, struct sk_buff *from, int len, int hlen)
+ 	}
+ 	skb_shinfo(to)->nr_frags = j;
+ 
++	skb_shinfo(to)->flags |= skb_shinfo(from)->flags & SKBFL_SHARED_FRAG;
++
+ 	if (i > 0 && from->unreadable)
+ 		to->unreadable = 1;
+ 
+-- 
+2.43.0
+
+
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a91b74e41b09..a70280195436 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -49,6 +49,7 @@ in
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
             kernelPatches.libbpf_C23_compat
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
 
@@ -57,6 +58,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
 
@@ -65,6 +67,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
 
@@ -73,6 +76,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
 
@@ -81,6 +85,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
 
@@ -89,6 +94,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag
           ];
         };
 
@@ -115,6 +121,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
 
@@ -126,6 +133,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
         linux_xanmod_stable = xanmodKernels {
@@ -133,6 +141,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
         linux_xanmod_latest = xanmodKernels {
@@ -140,6 +149,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.skb_zerocopy_shared_frag_pre_7_3
           ];
         };
       }
