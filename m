From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: remove tsidp subPackage
Date: Sat, 01 Nov 2025 21:31:52 +0000
Message-ID: <457628.c3476863222@nixpkgs.nixlore.dev>
In-Reply-To: <457628@nixpkgs.nixlore.dev>
References: <457628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457628#issuecomment-3476863222
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you say more about why this would be a breaking change? Just because `$out/bin/tsidp` would be no longer produced from the `tailscale` derivation?

That is technically a breaking change, as users can rely on it. It's been in the tailscale package for the entirety of the 25.11 release cycle(was introduced in #375067 which was part of 25.05), and so removing it at this point I would consider unacceptable per the breaking changes policy. If it was a separate output like `derper`, then it could be added as `passthru.tsidp` and would not(I believe) be breaking anymore, since the path would be the same, but since this is in the main output, I do consider it breaking.
