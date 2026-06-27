From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 11:39:30 +0000
Message-ID: <535825.c4817218773@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4817218773
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end, it looks like a lot of simplifications could be made by just removing the `features` attribute all together. Instead, whenever a kernel feature is required, we could instead directly check the kernel's config attributes. 

It's a little bit less flexible if those kernel config change names upstream, but more straightforward to understand and work with I think.

In the extreme case of the user packaging a prebuilt kernel, they would still have to provide a config with at least the few options that are being checked by the rest of nixpkgs/NixOS.

Of course, this wouldn't be a solution for `26.05` as it would change the user interface.
