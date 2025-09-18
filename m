From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty{,-bin}: 1.1.3 -> 1.2.0
Date: Thu, 18 Sep 2025 14:00:04 +0000
Message-ID: <443221.c3307625785@nixpkgs.nixlore.dev>
In-Reply-To: <443221@nixpkgs.nixlore.dev>
References: <443221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443221#issuecomment-3307625785
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussions with someone who works on the Zig compiler, it seems that the issue has something to do with the amount of CPU cores. When there's too many cores Zig splits the compilation unit into a ton of shards, and somewhere in that process we're hitting a data race that causes an undertested code path to crash.

The root cause though is that we're doing some incorrect handling with the build system, which needs to be fixed for Ghostty to compile on Zig 0.15 anyways. So I think the best course of action would be to make a patch to the build script and backport that to 1.2.0 manually, or to somehow make Hydra build Ghostty with fewer cores (<32 seems to work fine)
