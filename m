From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Mon, 01 Jun 2026 18:38:07 +0000
Message-ID: <526821.c4595442394@nixpkgs.nixlore.dev>
In-Reply-To: <526821@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#issuecomment-4595442394
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I did NOT implement this by adding `[!UNAVAIL=return]` after `dns` as discussed in (#291108):

```
hosts:     mymachines mdns_minimal [NOTFOUND=return] files myhostname dns [!UNAVAIL=return] mdns
```

That would treat `mdns` as a fallback for `dns` when `dns` is unavailable which, IMO, is incorrect. Whether or not we use mDNS shouldn't depend on whether or not our DNS server is available.
