From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Thu, 06 Nov 2025 18:03:09 +0000
Message-ID: <458867.c3498675191@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3498675191
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally I guess it should be 3.a but that is unlikely to be a reasonable goal short/mid term.

3.c does not seems adequate for the use cases we have within have nixpkgs, quickly looking at the list of packages using `CGO_ENABLED=0` some are relatively exposed/sensitive like `tailscale`, `traefik` or `authentik`.

So I vote 3.b after the release. This way external consumers can still adjust their workflow if they need fully static binaries and we have the "safe" option by default within nixpkgs/NixOS.
