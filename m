From: "DragonWork" <DragonWork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nixos/postfix-tlspol: make tlsrpt depend on tlsrpt service
Date: Sat, 15 Nov 2025 17:26:48 +0000
Message-ID: <456744.c3536699019@nixpkgs.nixlore.dev>
In-Reply-To: <456744@nixpkgs.nixlore.dev>
References: <456744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456744#issuecomment-3536699019
X-GitHub-Login: DragonWork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/456728#issuecomment-3536706358

> `QUERYwithTLSRPT` should be used when the installed Postfix version is 3.10 or newer, regardless of the state of the TLSRPT option in the Postfix configuration. Especially Postfix 3.10.5 and later use the additional data provided by postfix-tlspol to find the correct MX domains to connect to MTA-STS-protected mail destinations.
> 
> If you use `QUERY` with Postfix 3.10.5+, Postfix will use the legacy way of DNS MX lookup for the domain, which theoretically can differ from the hosts provided by the MTA-STS policy (but usually should be the same).
> 
> The user can still disable TLSRPT in the Postfix configuration without side-effects. 👍🏻
