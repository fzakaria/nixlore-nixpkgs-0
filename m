From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: make it read /etc/whois.conf
Date: Fri, 20 Mar 2026 10:00:20 +0000
Message-ID: <501565.c4096955043@nixpkgs.nixlore.dev>
In-Reply-To: <501565@nixpkgs.nixlore.dev>
References: <501565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501565#issuecomment-4096955043
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I understand, this change makes `whois` read `/etc/whois.conf` by passing CONFIG_FILE at build time.
> 
> While this matches behavior in other distributions, I was wondering if this introduces a dependency on a mutable system path outside the Nix store.
> 
> Is this considered acceptable for this package, or should configuration ideally be handled differently in Nixpkgs?

I will introduce a NixOS module(maybe also a darwin one) for `whois`, once this PR is merged, so that we can make `/etc/whois.conf` a static link to nix store, or users can just edit it as a standard file. That's the way how we treat them files under `/etc`.
