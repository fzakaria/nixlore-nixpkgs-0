From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizip: install missing `ints.h` header
Date: Thu, 26 Feb 2026 23:26:56 +0000
Message-ID: <492959.c3969838392@nixpkgs.nixlore.dev>
In-Reply-To: <492959@nixpkgs.nixlore.dev>
References: <492959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492959#issuecomment-3969838392
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'm seeing similar build failures on `staging-next-25.11`:

- `qt6.qtwebengine`: https://hydra.nixos.org/build/322951570/nixlog/1
- `freexl`: https://hydra.nixos.org/build/322568856/nixlog/1 (after peeking into `config.log`)

FYI, the patch could also be fetchpatched from https://github.com/madler/zlib/commit/cb14dc9ade3759352417a300e6c2ed73268f1d97, assuming `develop` is sufficiently stable.

Opened a similar PR against `staging-next-25.11` as this would need manual backporting anyway AFAIK if we wanna land this on `staging-next-25.11`: https://github.com/NixOS/nixpkgs/pull/494513.

In case that's preferred, I'd of course also be fine to wait until there's a corresponding commit to cherry-pick.
