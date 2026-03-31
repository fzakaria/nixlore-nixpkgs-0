From: "jennydaman" <jennydaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: systemd service sandboxing configuration
Date: Tue, 31 Mar 2026 02:04:12 +0000
Message-ID: <499861.c4159302958@nixpkgs.nixlore.dev>
In-Reply-To: <499861@nixpkgs.nixlore.dev>
References: <499861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499861#issuecomment-4159302958
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`MemoryDenyWriteExecute` causes monerod to crash.
```
Process 76935 (monerod) of user 991 dumped core.

Module /nix/store/s42l6hifprw2i1bscwksg2fa2ip8jvsm-monero-cli-0.18.4.5/bin/monerod without build-id.
Module libgmp.so.10 without build-id.
Module libnettle.so.8 without build-id.
Module libhogweed.so.6 without build-id.
Module libevent-2.1.so.7 without build-id.
Module libusb-1.0.so.0 without build-id.
Module libncursesw.so.6 without build-id.
Module libboost_atomic.so.1.86.0 without build-id.
Module libgcc_s.so.1 without build-id.
Module libstdc++.so.6 without build-id.
Module libminiupnpc.so.21 without build-id.
Module libboost_serialization.so.1.86.0 without build-id.
Module libboost_thread.so.1.86.0 without build-id.
Module libboost_date_time.so.1.86.0 without build-id.
Module libunbound.so.8 without build-id.
Module libhidapi-libusb.so.0 without build-id.
Module libreadline.so.8 without build-id.
Module libzmq.so.5 without build-id.
Module libboost_program_options.so.1.86.0 without build-id.
Module libboost_filesystem.so.1.86.0 without build-id.
Module libboost_chrono.so.1.86.0 without build-id.
Stack trace of thread 77424:
#0  0x00007f52b4299000 n/a (n/a + 0x0)
#1  0x0000563b60852377 rx_set_miner_thread (/nix/store/s42l6hifprw2i1bscwksg2fa2ip8jvsm-monero-cli-0.18.4.5/bin/monerod + 0x6e2377)
#2  0x0000563b60a85cba _ZN10cryptonote5miner13worker_threadEv (/nix/store/s42l6hifprw2i1bscwksg2fa2ip8jvsm-monero-cli-0.18.4.5/bin/monerod + 0x915cba)
#3  0x00007f52b4bcfcf7 thread_proxy (libboost_thread.so.1.86.0 + 0xccf7)
#4  0x00007f52b3c9dd53 start_thread (libc.so.6 + 0x9dd53)
#5  0x00007f52b3d25404 __clone (libc.so.6 + 0x125404)
```
I added `RemoveIPC`, `CapabilityBoundingSet`, and `SystemCallFilter`. I did not add `UMask` nor `RestrictAddressFamilies`. If you have a good understanding of these options, would you set these on my branch?
