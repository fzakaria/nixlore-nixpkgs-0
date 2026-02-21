From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: allow socket db connection
Date: Sat, 21 Feb 2026 06:59:54 +0000
Message-ID: <492411.c3938319379@nixpkgs.nixlore.dev>
In-Reply-To: <492411@nixpkgs.nixlore.dev>
References: <492411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492411#issuecomment-3938319379
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, replacing 

```
systemd.services.blocky.serviceConfig.RestrictAddressFamilies =
from [ "AF_INET" "AF_INET6" ];
to [ "AF_UNIX" ]; 
```

is
- simple to understand
- less code
- less restrictive in general

Hardening against local sockets as soon AF_INET* is allowed provides no more real security guaranties at all.

May even leave some space for some future socket based DNSTap https://github.com/NixOS/nixpkgs/pull/412019 based analysis soc platform based on nixos.
