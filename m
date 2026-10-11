From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] miniupnpd: require nftables, drop iptables support
Date: Sun, 11 Oct 2026 01:41:14 +0000
Message-ID: <566944.rc4239886212@nixpkgs.nixlore.dev>
In-Reply-To: <566944.patch.e02eb6ee6e25@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev> <566944.patch.e02eb6ee6e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944#discussion_r4239886212
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix

@booxter I ran into the same issue as the reporter and had similar changes to this test to make it work. Although there are a couple of changes I suggest:

* The changes on L181-L185 and L198-L203 can be reverted to original. 
* Then add `bind-address-ipv6 = "::";` attribute to `services.transmission.settings` in `transmissionConfig`:

```suggestion
          message-level = 2;
          bind-address-ipv6 = "::";
```

There's a known issue in upstream where `transmission-remote` is unable to download remote asset in dual stack network environment but remote only has ipv4 source [1].

[1] https://github.com/transmission/transmission/issues/7229
