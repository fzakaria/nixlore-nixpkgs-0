From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.10.2 -> 1.11.0
Date: Sat, 23 May 2026 11:28:50 +0000
Message-ID: <505000.c4525173012@nixpkgs.nixlore.dev>
In-Reply-To: <505000@nixpkgs.nixlore.dev>
References: <505000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505000#issuecomment-4525173012
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle looks like Meson header checks are failing because they expect to be able to end the compiler command line with `-O0 -U_FORTIFY_SOURCE -Werror` and have that work, but we set `-D_FORTIFY_SOURCE=3` _after_ the flags Meson can set.  What's the right thing to do here?  Instinctively I'd think that build systems should still be able to override `_FORTIFY_SOURCE` when they want to (which would mean setting `_FORTIFY_SOURCE` in the _before_ flags), but I get the impression it's intentionally forced on in Nixpkgs with no way for build systems to override.
