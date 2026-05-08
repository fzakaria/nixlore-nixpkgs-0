From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elinks: build with meson
Date: Fri, 08 May 2026 19:11:04 +0000
Message-ID: <515347.c4409147103@nixpkgs.nixlore.dev>
In-Reply-To: <515347@nixpkgs.nixlore.dev>
References: <515347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515347#issuecomment-4409147103
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor

1. **About `libcss` and `libdom` propagated deps**: these dependencies already appear in the `Requires` field of the generated pkg-config `.pc` files, so putting them into `propagatedBuildInputs` is appropriate. This is also preferable to forcing every consumer package to manually add the same dependencies.

2. **About outputs / license / extra inputs**: splitting outputs was mainly done because it’s straightforward to do so. Regarding the license, I didn’t “change” it; I just documented it more clearly in line with upstream’s own wording (see https://github.com/rkd77/elinks/blob/master/COPYING). As for adding dependencies: some are required for the Meson build to work at all, and some follow other distros’ packaging choices (e.g. Arch Linux) to enable basic functionality such as Lua scripting.
