From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: update via Varlink instead of parsing bootctl status
Date: Wed, 01 Jul 2026 12:31:36 +0000
Message-ID: <537350.c4854826304@nixpkgs.nixlore.dev>
In-Reply-To: <537350@nixpkgs.nixlore.dev>
References: <537350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537350#issuecomment-4854826304
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we do the same varlink thing for the `bootctl install` path as well? Would be great to just get rid of the old way of using `bootctl` altogether. Other than that, this LGTM.

There is some behaviour difference between varlink and bootctl, made a PR to make things more configurable upstream: https://github.com/systemd/systemd/pull/42838

I think we should wait with the install path until upstream agreed on those changes. I think we should just merge this PR as-is now to fix the actual issue, and once the upstream PR is merged, we can use the new params to drop the env vars, and also use varlink for the install path.
