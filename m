From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-oneapi-toolkit: fix C++ standard library headers in stdenv
Date: Sat, 26 Sep 2026 05:00:42 +0000
Message-ID: <567058.patch.c5ae3c17d061@nixpkgs.nixlore.dev>
In-Reply-To: <567058@nixpkgs.nixlore.dev>
References: <567058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567058/commits/c5ae3c17d0615d53c1778d28e69bcb7174b38755
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapped icpx could not find libstdc++ headers, so any C++ source
failed with e.g. "'type_traits' file not found". This broke the
headers-available and sycl-compile passthru tests.

cc-wrapper only adds libstdc++ include paths when the compiler sets
langCC, which the unwrapped icpx shim did not. Set it.

Assisted-by: Claude Code with Opus 5.5 medium (Anthropic)
---
[nixlore: this commit changes 53960 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/c5ae3c17d0615d53c1778d28e69bcb7174b38755.patch
