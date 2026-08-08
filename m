From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nsswitch: Resolution of MDNS/LLMNR domain names often returns invalid addresses
Date: Sat, 08 Aug 2026 23:29:08 +0000
Message-ID: <550640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550640
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you try to connect to a `hostname.local` hostname (MDNS) or bare `hostname` (LLMNR) you will randomly get an EINVAL error:

```
$ ssh my-cute-box.local
ssh: connect to host my-cute-box.local port 22: Invalid argument
```

This is because `my-cute-box`, as is standard, has an IPv6 link-local address and is advertising it. `ssh` is calling `getaddrinfo` to resolve the hostname, and the returned `sockaddr_in6` lacks the required scope ID.

This seems to happen because NixOS points glibc's resolver towards a local nscd server. But whoever designed the IPv6 requests of the nscd protocol apparently forgot to include scope ID in the returned address responses. The result is that even if the original NSS resolver module correctly returns scope ID to glibc (like `resolve` does) the fact we have this nscd proxy in the middle necessarily destroys it. Not sure how to go about this, and not even sure what a workaround would be other than disabling ipv6. I guess we could filter out link-local IPv6 addresses entirely.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550640
