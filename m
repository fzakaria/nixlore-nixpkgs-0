From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build on aarch64-darwin
Date: Mon, 13 Jul 2026 21:52:37 +0000
Message-ID: <541557.c4963078399@nixpkgs.nixlore.dev>
In-Reply-To: <541557@nixpkgs.nixlore.dev>
References: <541557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-4963078399
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Bazel's [`layering_check`](https://bazel.build/docs/bazel-and-cpp#toolchain-features) is causing it to complain about SIMD headers (`arm_neon.h`). This is only supported on Clang which makes sense why upstream Verible hasn't noticed any problems, but I thought this was supposed to be disabled on Darwin...
