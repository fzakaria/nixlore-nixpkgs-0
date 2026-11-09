From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: register plasma6 packages for dbus
Date: Mon, 09 Nov 2026 11:42:55 +0000
Message-ID: <585395.c6739204547@nixpkgs.nixlore.dev>
In-Reply-To: <585395@nixpkgs.nixlore.dev>
References: <585395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585395#issuecomment-6739204547
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably figure out which ones of those actually need to be dbus activated and just add those tbh

I considered that, but it felt like a real maintenance burden over time. With #573943 we will construct a `buildEnv` from everything that's in `dbus.packages` and so derivations without any dbus files, will simply not produce anything in the result of that `buildEnv`, so I think the ROI is very low here.

The cost would be that you regularly need to check that none of the packages that you didn't add, gained dbus files, which in practice probably no one will do.
