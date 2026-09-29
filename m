From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Tue, 29 Sep 2026 15:44:43 +0000
Message-ID: <567698.c5893612222@nixpkgs.nixlore.dev>
In-Reply-To: <567698@nixpkgs.nixlore.dev>
References: <567698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698#issuecomment-5893612222
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: found a related issue while testing FUSE-in-a-container on a sibling PR — https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5893459001. Doesn't affect this PR directly (this one already uses a real VM test node with `programs.fuse.enable`, not a container), but relevant context if a container-based approach is ever considered for FUSE-dependent suites: the Nix build sandbox has no `/dev/fuse` to bind into a nested `systemd-nspawn` container, so that only works with a genuine VM.
