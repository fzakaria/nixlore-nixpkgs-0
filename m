From: "JustinLex" <JustinLex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: Add iproute2 to runtime dependencies
Date: Wed, 10 Jun 2026 08:46:51 +0000
Message-ID: <529475.c4668284485@nixpkgs.nixlore.dev>
In-Reply-To: <529475@nixpkgs.nixlore.dev>
References: <529475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529475#issuecomment-4668284485
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see. I think this is specifically caused by their userspace wireguard tunnel. Can you try reproducing with both in-tunnel IPv6 and DAITA enabled?

It appears that mullvad-vpn's usage of ip addr is here:
https://github.com/mullvad/mullvadvpn-app/blob/935fd08b90149a4f26d8e95e00048d2c4e93fc8b/talpid-tunnel/src/tun_provider/unix.rs#L183

This seems to be used by gotatun, their userspace implementation of wireguard, which [seems to be enabled when DAITA is enabled](https://github.com/mullvad/mullvadvpn-app/blob/935fd08b90149a4f26d8e95e00048d2c4e93fc8b/talpid-types/src/net/wireguard.rs#L61).

I just tested now to disable DAITA and in-tunnel IPv6 is working for me now, at least.

I will fix the error in this PR so that we can fix the broken combination of DAITA+in-tunnel IPv6 on NixOS.
