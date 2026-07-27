From: "igorvolocRC" <igorvolocRC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Mon, 27 Jul 2026 22:14:53 +0000
Message-ID: <546440.c5097390881@nixpkgs.nixlore.dev>
In-Reply-To: <546440@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440#issuecomment-5097390881
X-GitHub-Login: igorvolocRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi Thanks for running this. The failure was Node exhausting its default ~2 GiB heap during `electron-vite build` on the hosted `aarch64-darwin` runner. Fixed in e73ba3a9fffd by setting a 4 GiB build-time heap limit. `nix build --no-link --print-build-logs --option sandbox true .#opencode-desktop` now completes locally on `aarch64-darwin`, and the updated Nixpkgs CI run passes.
