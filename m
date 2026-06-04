From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix shellcheck for bridge reload
Date: Thu, 04 Jun 2026 08:44:48 +0000
Message-ID: <527817.c4620500750@nixpkgs.nixlore.dev>
In-Reply-To: <527817@nixpkgs.nixlore.dev>
References: <527817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527817#issuecomment-4620500750
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think what shellcheck is suggesting here is very good: we don't actually care about the preserving lines because there's one interface name per line and they don't split since spaces aren't allowed. Moreover one test is failing after this change:

- ✓ nixosTests.containers-extra_veth
- ✓ nixosTests.containers-hosts
- ✗ nixosTests.containers-restart_networking 
- ✓ nixosTests.libreswan
- ✓ nixosTests.rstp
- ✓ nixosTests.systemd-initrd-bridge
- ✓ nixosTests.yggdrasil

Also, unless you're fixing a bug, these sort of changes shouldn't be backported to stable.
