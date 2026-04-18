From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Sat, 18 Apr 2026 12:08:05 +0000
Message-ID: <507728.c4273607243@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4273607243
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Thanks a lot for the review

----

Some updates on what has happened since:

Canary moved to the distro layout too, since I opened this PR, canary jumped from 0.0.946 straight to 1.0.927 and is now on the same distro format as development

Added canary to `DISTRO_VARIANTS` in `update.py` so both channels go through the same code path, stable and ptb are still on the old plain-tarball layout, untouched

Dropped the hardcoded module list new manifest ships 12 modules on both canary and development (adds `discord_cloudsync`, `discord_dispatch`, `discord_game_utils`, `discord_krisp`, `discord_modules`, `discord_rpc`, `discord_zstd`), so `REQUIRED_MODULES` was outdated, `update.py` just iterates over whatever the manifest advertises now

New runtime deps for canary/dev native modules, the bundled .node files want:	

libssl.so.1.1 / libcrypto.so.1.1 -> openssl_1_1
libpulse.so.0 -> libpulseaudio

Added both to `buildInputs` gated on `isDistro` so stable/ptb are unaffected

One annoying thing: `openssl_1_1` is obv marked as insecure, so canary/dev will need `NIXPKGS_ALLOW_INSECURE=1` or add `openssl-1.1.1w` to `permittedInsecurePackages`

This is upstream Discord shipping native modules linked against openssl 1.1, not something I can really fix here, open to ideas if anyone has a cleaner approach
