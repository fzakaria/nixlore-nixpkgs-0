From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sun, 28 Jun 2026 20:21:20 +0000
Message-ID: <532842.c4827283866@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4827283866
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, what are our options?

* Building twice independently (lore and loreserver)
* Building once keeping both lore and loreserver in the same package
* Building once and doing symlinkJoin for lore and loreserver
* Using useClient and useServer in one lore package that just exposes the relevant package

My personal preference from high to low is 3 > 1 > 4 > 2, but I've never packaged anything so take this as a grain of salt.

I don't know why the symlinkJoin is a hack. Are there any problems with it?
