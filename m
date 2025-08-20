From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Modular services `configData` (`etc` subdir)
Date: Wed, 20 Aug 2025 07:51:53 +0000
Message-ID: <435060.c3204694617@nixpkgs.nixlore.dev>
In-Reply-To: <435060@nixpkgs.nixlore.dev>
References: <435060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435060#issuecomment-3204694617
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @aanderse.

> very compatible with systemd in that any change to argv will automatically cause a restart...

I suspect that service managers that do not natively operate this way can be made to do so with a wrapper, but I don't have proof. Alternatively, doing a restart instead of a reload is perhaps acceptable for a less capable service manager.

> `reloadTriggers`

Let's do those in a separate PR. I've checked nix-processmgmt, and it doesn't [seem](https://github.com/svanderburg/nix-processmgmt/blob/master/nixproc/backends/systemd/generate-systemd-service.nix) to handle this aspect, so maybe this requires some tinkering, or more likely we should just have it and see if it causes problems for service managers other than systemd and finit.

Anyway, I didn't plan to implement this on my own until I realized we don't really have much of an established pattern for this kind of thing yet and it wouldn't be trivial. Now we have an example.

Also we should really expand the contributor base for this stuff. Would you like to implement the `reloadTriggers` option?
