From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: systemd service sandboxing configuration
Date: Tue, 31 Mar 2026 08:27:31 +0000
Message-ID: <499861.c4160837798@nixpkgs.nixlore.dev>
In-Reply-To: <499861@nixpkgs.nixlore.dev>
References: <499861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499861#issuecomment-4160837798
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I just tested. This works:
```nix
UMask = "0077";
RestrictAddressFamilies = [
  "AF_INET"
  "AF_INET6"
  "AF_NETLINK"
];
```
Unfortunately netlink is also needed by libzmq (it seems it tries to resolve interfaces names).
