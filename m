From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.5.2 -> 2026.11
Date: Thu, 18 Jun 2026 12:35:20 +0000
Message-ID: <532953.c4741978878@nixpkgs.nixlore.dev>
In-Reply-To: <532953@nixpkgs.nixlore.dev>
References: <532953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532953#issuecomment-4741978878
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Claude:

- The update failures are because v2026.7 started fetching DXC in the build, initially only for Windows and `x86_64-linux`: shader-slang/slang#10684

- The reason this particular PR gets a different failure message is because v2026.11 started trying to build DXC from source instead of just fetching a prebuilt binary: shader-slang/slang#10935

- The reason Darwin builds fail too is because v2026.11 also enabled DXC source builds for macOS: shader-slang/slang#11461

- And so the `aarch64-linux` build still succeeds because those three changes were gated to not apply to it.
