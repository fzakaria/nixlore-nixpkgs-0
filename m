From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athas: 0.7.2 -> 0.17.0
Date: Fri, 23 Oct 2026 13:43:06 +0000
Message-ID: <577692.rc4360176512@nixpkgs.nixlore.dev>
In-Reply-To: <577692.rc4359313117@nixpkgs.nixlore.dev>
References: <577692@nixpkgs.nixlore.dev> <577692.rc4359313117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577692#discussion_r4360176512
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/athas/package.nix b/pkgs/by-name/at/athas/package.nix

Thanks for the updates! The updater marker, restored platform list, and removal of --ignore-version-mismatches look good.

Adding `--cpu="*" --os="*"` looks reasonable for including both architectures’ dependencies with a shared hash, as described in the [Bun documentation](https://bun.sh/docs/pm/cli/install#platform-specific-dependencies). Could you also verify an aarch64-linux build of the latest revision to confirm the dependency output works on ARM? That verification was part of my original request, and I don’t see a build result reported yet.

One small correction: doCheck here controls Cargo tests, not frontend tests. Could you adjust the comment to explain which Rust tests require a display/WebKitGTK environment, or the actual reason they’re disabled?
