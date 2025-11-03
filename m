From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.25 -> 1.0.35 (built from source)
Date: Mon, 03 Nov 2025 04:38:00 +0000
Message-ID: <457816.c3478878424@nixpkgs.nixlore.dev>
In-Reply-To: <457816@nixpkgs.nixlore.dev>
References: <457816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457816#issuecomment-3478878424
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I finally managed to build from source. Could you give some feedback? 
Here some context:
- in `opencode.src-with-node_modules`:
  - Since the build script depends on isolated builds from bun 1.3.0 (which places separated `node_modules` directories into packages instead of a global one) we populate the sources with the node dependencies. Accordingly, in the main derivation we override the unpack phase to just copy all files from `opencode.src-with-node_modules`.
  - The build script fetches and packs `@opentui/core` and `@parcel/watcher`. Thus we patched the build script to split the fetching/packing part from the building part. Here, we only execute the fetching part with the `--npm-pack-only` argument.
  - `SSL_CERT_FILE` and `NODE_EXTRA_CA_CERTS` are required for `npm pack` to work.
- during the build step we skip the fetching/packaging part with the `no-npm-pack` argument. the build script patch doesn't have to be applied here, since the sources are copied from the previous step where it already was applied.
- finally, we provide `fzf` and `ripgrep` to opencode, which I should have added before, as those are runtime deps.

The hash for `x86_64-linux` is still missing. I'll fill it in later when I have access to a Linux machine.
