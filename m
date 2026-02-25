From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix package reference in setup hook
Date: Wed, 25 Feb 2026 11:02:47 +0000
Message-ID: <493437.c3958474222@nixpkgs.nixlore.dev>
In-Reply-To: <493437@nixpkgs.nixlore.dev>
References: <493437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493437#issuecomment-3958474222
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I was going in the same direction with my fix, but with a slightly different implementation: https://github.com/NixOS/nixpkgs/pull/493988 . I prefer that one because your solution moves away from the [compatibility with `__structuredAttrs`](https://github.com/NixOS/nixpkgs/issues/205690) and [reliance on `substituteAll`](https://github.com/NixOS/nixpkgs/issues/237216) that the original PR was trying to accomplish. 

`makeSetupHook` needs some work (e.g. it explicitly sets `__structuredAttrs = false;`), so my fix is also a workaround for now, hopefully things can be set up to work more ergonomically later.
