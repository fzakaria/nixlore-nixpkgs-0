From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ld64: fix undefined behavior in fixup iterators
Date: Mon, 20 Jul 2026 13:16:40 +0000
Message-ID: <543790.c5022670426@nixpkgs.nixlore.dev>
In-Reply-To: <543790@nixpkgs.nixlore.dev>
References: <543790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543790#issuecomment-5022670426
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit frustrating. I actually fixed this issue in my original PR for https://github.com/NixOS/nixpkgs/pull/307880, but since it was only triggering when ld64 was built with LTO, I dropped the patch in response to feedback. 😓

(There are also unaligned pointer access in several places, which is UB, but those have been an issue … yet.)

Does this also fix the issue with enabling `libcxxhardeningfast` (see https://github.com/NixOS/nixpkgs/pull/536365)? An easy test for that is removing the hardening disable and trying to build Glib. If the issue still exists, the linker should crash during the build.
