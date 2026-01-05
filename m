From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier.services.default: init
Date: Mon, 05 Jan 2026 03:54:36 +0000
Message-ID: <476861.c3708854141@nixpkgs.nixlore.dev>
In-Reply-To: <476861@nixpkgs.nixlore.dev>
References: <476861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476861#issuecomment-3708854141
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good idea to directly use sysctl in preStart, since it disrupts the existing module system. Perhaps we just let users who need kernel forwarding manually configure the sysctl options, as is done in other distributions.

- [x] Has a NixOS VM test
- [x] Has a `meta.maintainers` attribute
- [x] Systemd-specific definitions are behind `optionalAttrs (options ? systemd)` to promote portability.
- [x] `_class = "service"`
- [x] Modular services provided through `passthru.services` must override the default of the package option using `finalAttrs.finalPackage`
- [ ] Is the modular services infrastructure sufficient for this service? If one or more features are not covered, comment in https://github.com/NixOS/nixpkgs/issues/428084
