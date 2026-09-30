From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: 3.1.20260828 -> 3.1.20260906
Date: Wed, 30 Sep 2026 09:23:10 +0000
Message-ID: <563984.r5364237499@nixpkgs.nixlore.dev>
In-Reply-To: <563984@nixpkgs.nixlore.dev>
References: <563984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563984#pullrequestreview-5364237499
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux with this change applied to e158d9e, which has 3.1.20260828 like master. The source fetches with the new hash.

- **Builds** for linux 5.10, 6.1, 6.6, 6.12, 6.18 and 7.2. It fails on 5.15.221 with ``static declaration of 'timer_delete' follows non-static declaration`` (compat.h's `timer_delete` shim for kernels below 6.1.91 collides with the one 5.15 stable now has), but 3.1.20260828 fails there the same way, so that is not a regression.
- **NixOS tests:** `amneziawg` and `amneziawg-quick` from nixos/tests/wireguard pass with this version on the default (6.18) and latest (7.2) kernels.
- **The upstream fix** (amnezia-vpn/amneziawg-linux-kernel-module@4569c4c67f3a57414969260cafbbd04694fbaae0, no random trailers on I1-I5 and junk packets): in a two-VM test on 6.18 with `RandomTrailers = on`, a 64-byte `I1 = **` and `Jc = 3`, `Jmin = 40`, `Jmax = 70`, the UDP payload sizes the responder got first (I1, three junk packets, handshake initiation) were `[273, 335, 386, 388, 271]` with 3.1.20260828 and `[64, 62, 42, 52, 278]` with this version. The tunnel came up with both.
- An AWG 2.0 style config (H1-H4 ranges, S1-S4, `I1 = <r 2>**`, `Jc = 5`, no RandomTrailers) also works with this version on 6.18: I1 was 32 bytes, the junk packets stayed within 10-50, and ping went through the tunnel.

In the fix-test VMs the loaded module was identified by its `srcversion`, matched against the host-built modules; the nodes of the four upstream test runs carry amneziawg-3.1.20260906 (checked by eval).

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

Reviewed-by: ferris-qq <ferris-qq@users.noreply.github.com>
