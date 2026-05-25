From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vg: move NIX_CFLAGS_COMPILE into env for consistency
Date: Mon, 25 May 2026 14:03:38 +0000
Message-ID: <523986.c4534860104@nixpkgs.nixlore.dev>
In-Reply-To: <523986@nixpkgs.nixlore.dev>
References: <523986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523986#issuecomment-4534860104
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I wasn't aware of this move, but I see that it's part of the `structuredAttrs` migration. Are there any drawbacks to having `NIX_CFLAGS_COMPILE` be outside of `env` aside from consistency?

Variables outside of `env` are not exported anymore if `structuredAttrs` is enabled, so if anything relies on that it might break, but it seems the cc-wrapper picks it up anyway (and takes care of eventually exporting things / passing them to the compiler).
