From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: fix build for linux
Date: Wed, 30 Sep 2026 12:57:36 +0000
Message-ID: <568618.c5911761064@nixpkgs.nixlore.dev>
In-Reply-To: <568618@nixpkgs.nixlore.dev>
References: <568618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568618#issuecomment-5911761064
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux build passes, but [aarch64-linux still fails](https://github.com/Prince213/nixpkgs-review-gha/actions/runs/36714689350/job/109884680841) with `undefined reference to __extendxftf2` from Zig's UBSan runtime. `bundle_ubsan_rt` remains enabled, so Rust's builtins don't cover everything needed on that target.

My [herdr-nix](https://github.com/kevinpita/herdr-nix) now packages 0.9.3 without this patch. Its [last successful CI build was 0.9.2](https://github.com/kevinpita/herdr-nix/actions/runs/36631381339), using GCC 15.3.0. This nixpkgs build uses GCC 16.2.0, so my successful build doesn't establish that the workaround is unnecessary here.

Could you fix the ARM64 link failure or restrict this workaround to x86_64 before merging?

AI-assisted with Codex.
