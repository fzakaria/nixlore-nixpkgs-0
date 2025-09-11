From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Thu, 11 Sep 2025 11:56:46 +0000
Message-ID: <438765.c3280216159@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3280216159
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> People already are on broken kernel, and we're not able to disable tailscale test for that very kernel to unblock updates?

Not everyone is on the broken kernel.

> This means I can't upgrade the kernel from 6.12.45 to 6.12.46 without disabling tailscale. This is just awful.

You're more than welcome to override the tailscale package to skip those individual tests, or skip all tests if this is not a regression that affects you. Nix makes this trivially easy.

`tailscale.overrideAttrs(oa: { doCheck = false; })`

This is not something we can ship for everyone knowing it is broken.

> automatic updates need to be back to working with tailscale or other packages

Automatic updates work when there are no breakages. This is a breakage and as such requires manual intervention. Whether you want to use a kernel not faced with this regression, or opt out of the tests if you don't require any of the tailscale features it checks which wont work.

Kernel regressions that affect critical networking tooling are a big deal. It's much more important to have the issue raised than to silently succeed and now you've deployed a broken tailscale setup and potentially can't connect to the machine to fix it.
