From: "cRolandoJr" <cRolandoJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq-go: 4.53.3 -> 4.54.1
Date: Thu, 01 Oct 2026 23:42:12 +0000
Message-ID: <569091.c5942809507@nixpkgs.nixlore.dev>
In-Reply-To: <569091@nixpkgs.nixlore.dev>
References: <569091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569091#issuecomment-5942809507
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you see why those other builds broke?

Thanks for running the review! I looked into the three failures and none of them come from this bump:

- jaspr_cli and webdev fail in configurePhase with `ln: failed to create symbolic link 'pubspec.lock' -> ''`. Their `yq -i` call lives in `preBuild`, so yq-go never even runs before the failure. I reproduced the same error on master (2e32022d4) with yq-go 4.53.3. Both are also listed in #566956 (packages that have never built successfully on Hydra).
- dorion fails because its dependency webkitgtk 2.54.0 doesn't configure: `Volk is required for USE_VULKAN`. yq-go is not in webkitgtk's build closure.

The remaining 12 reverse dependencies (k3s, renovate, kata-runtime, serverpod_cli, …) built fine on both Linux platforms.
