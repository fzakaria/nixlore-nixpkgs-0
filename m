From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 03:46:32 +0000
Message-ID: <452799.c3413721502@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3413721502
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as far as systemd settings, ipv6 is explicitly allowed: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/komga.nix#L152-L156
> 
> [RestrictAddressFamilies](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RestrictAddressFamilies)

I saw, which is why it makes me think that something about systemd is making it fail. I am running systemd-resolved on this system, so /etc/resolv.conf is technically pointing to localhost, but AFAIK it should be accessible, no?

Also, I have added a bogus A record to the host, and I still get unknown host (instead of connection refused).
I should mention the Komga host itself has no IPv4 connectivity. But again, I think the issue is more about DNS than IP protocol.

EDIT: spoke too soon, I am getting connection refused (hard to tell between the restart, sorry about that) for IPv4 (which makes no sense but ok)

EDIT 2: Podman with `--net=host` works too. Is there an easy way to disable all the systemd hardening so I can rule that out?
