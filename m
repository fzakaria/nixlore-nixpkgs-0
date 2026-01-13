From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: boot fails if encrypted subdataset's encryption key isn't available
Date: Tue, 13 Jan 2026 23:53:55 +0000
Message-ID: <434524.c3747061533@nixpkgs.nixlore.dev>
In-Reply-To: <434524@nixpkgs.nixlore.dev>
References: <434524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434524#issuecomment-3747061533
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar scenario, I sent a ZFS encrypted backup to a host that now won't boot! That host is never intended to have that key.

One alternative would be to filter out datasets with `canmount=off` or `canmount=noauto` from the `zfs load-key` logic.
