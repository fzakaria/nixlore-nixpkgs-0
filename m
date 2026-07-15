From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build on aarch64-darwin
Date: Wed, 15 Jul 2026 17:18:46 +0000
Message-ID: <541557.c4983401717@nixpkgs.nixlore.dev>
In-Reply-To: <541557@nixpkgs.nixlore.dev>
References: <541557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-4983401717
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this to work by manually adding `-macos_version_min=10.15`, which feels... bad. I would have thought that `darwinMinVersionHook` would take care of this but I guess not. Before this gets merged I would appreciate some code review from a Darwin maintainer on the best way to go about this.

Also, removing `layering_check` in abseil-cpp is incredibly ham-fisted, but I could not figure out a better way to accomplish this (no amount of passing `--features=-layering_check` or modifying `.bazelrc` worked). What I still don't understand is that it looks like this feature was disabled on Darwin in Bazel [7.0.0](https://github.com/bazelbuild/bazel/commit/e124cac60671666a093549a4c9a559d35cd46ae6), so I don't know why it's enabled here (if I had to guess, perhaps some assumption that LLVM Clang -> Linux). I feel less bad about disabling this here given that it's unsupported in upstream.
