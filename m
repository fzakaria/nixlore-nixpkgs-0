From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: 0-unstable-2025-11-15 -> 0-unstable-2026-04-11, disable strictflexarrays1 to fix build
Date: Mon, 13 Apr 2026 21:54:53 +0000
Message-ID: <509090.c4239877894@nixpkgs.nixlore.dev>
In-Reply-To: <509090@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090#issuecomment-4239877894
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I was wrong about the initial diagnosis. The issue is not fortify itself, but `-fstrict-flex-arrays=1` not cooperating with fortify when used on a struct with a variable-length trailing member.

Disabling only `strictflexarrays1` (keeping fortify on) fixes the build. Amended the commit accordingly.

Upstream: https://github.com/open-watcom/open-watcom-v2/issues/1608#issuecomment-4239853638
