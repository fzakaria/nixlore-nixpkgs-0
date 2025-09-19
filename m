From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Fix $dev/.../source/arch for arm64 COMPAT_VDSO=y
Date: Fri, 19 Sep 2025 19:28:27 +0000
Message-ID: <444051.c3313549282@nixpkgs.nixlore.dev>
In-Reply-To: <444051@nixpkgs.nixlore.dev>
References: <444051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444051#issuecomment-3313549282
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per discussion on Matrix, I'm not going to touch `CONFIG_COMPAT_VDSO` because it means completely different things on x86 and arm64, and

- On x86, it's already off by default
- On arm64, it defaults to off for GCC, and defaults to on for Clang. If this is problematic for pkgsLLVM.linux whoever's handling that can disable it.
