From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2026.2 -> 2026.3
Date: Tue, 01 Sep 2026 13:42:11 +0000
Message-ID: <558694.c5494884303@nixpkgs.nixlore.dev>
In-Reply-To: <558694@nixpkgs.nixlore.dev>
References: <558694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558694#issuecomment-5494884303
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added an conditional broken flag so that the support window is defined.

It seems to work and the unsupported 5.10 Kernel build is skipped:

```
--------- Report for 'aarch64-linux' ---------
5 packages marked as broken and skipped:
linuxKernel.packages.linux_5_10.batman_adv linuxKernel.packages.linux_xanmod.batman_adv linuxKernel.packages.linux_xanmod_latest.batman_adv linuxKernel.packages.linux_xanmod_stable.batman_adv linuxKernel.packages.linux_zen.batman_adv

1 test built:
nixosTests.systemd-networkd-batadv

9 packages built:
alfred batctl linuxKernel.packages.linux_5_15.batman_adv linuxKernel.packages.linux_6_1.batman_adv linuxKernel.packages.linux_6_12.batman_adv linuxKernel.packages.linux_6_18.batman_adv linuxKernel.packages.linux_6_6.batman_adv linuxKernel.packages.linux_7_1.batman_adv linuxKernel.packages.linux_7_2.batman_adv
```

I'm not sure if the upper boundary should get the same treatment but given that (from my understanding) the chances are quite a bit higher that it would just work (if there were no relevant changes) i skipped that for now.
