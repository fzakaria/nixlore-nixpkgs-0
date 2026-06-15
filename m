From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: allow fwupd-refresh user to refresh metadata via polkit
Date: Mon, 15 Jun 2026 13:02:08 +0000
Message-ID: <526476.c4708186594@nixpkgs.nixlore.dev>
In-Reply-To: <526476@nixpkgs.nixlore.dev>
References: <526476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526476#issuecomment-4708186594
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is the same issue as this, which was fixed upstream [fwupd/fwupd#10494](https://github.com/fwupd/fwupd/pull/10494)

That's not sufficient for our use-case. With `allow_inactive`, polkit will accept the auth request when the user has a logind session (but the session can be inactive, before it had to be active). In our case though, we run this in a systemd service, and so the user that we run this as has no logind session at all, and still requires interactive auth with the polkit policy included in fwupd.
