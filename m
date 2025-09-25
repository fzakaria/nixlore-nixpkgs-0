From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Error: netavark: iptables: No such file or directory (os error 2)
Date: Thu, 25 Sep 2025 12:58:55 +0000
Message-ID: <443714.c3333830184@nixpkgs.nixlore.dev>
In-Reply-To: <443714@nixpkgs.nixlore.dev>
References: <443714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443714#issuecomment-3333830184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos module added it automatically to extraPackages which triggered a rebuild which was not good but it worked there out of the box.

> Podman as package should include all its mandatory dependencies

That is only determined on the config and on the type of firewall you are using. For example I am using nftables, so I don't need iptables but we cannot know that from a package perspective beforehand but we can know that in the module system.

But the change itself is fine, I just want to make sure that the way you are using podman is not truly supported and you will find more problems that could be similar to this.
