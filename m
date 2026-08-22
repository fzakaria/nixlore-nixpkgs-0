From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: expose driver libraries to NVENC probe
Date: Sat, 22 Aug 2026 20:53:21 +0000
Message-ID: <551599.c5382545125@nixpkgs.nixlore.dev>
In-Reply-To: <551599@nixpkgs.nixlore.dev>
References: <551599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551599#issuecomment-5382545125
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. On the PR's exact parent (`fd285fb00511`), `obs-studio.override { cudaSupport = true; }` enables `autoAddDriverRunpath` through [`default.nix:117-127`](https://github.com/NixOS/nixpkgs/blob/fd285fb00511ad28b570e9c42bb48c5bbb6e8d20/pkgs/applications/video/obs-studio/default.nix#L117-L127). The resulting `obs-nvenc-test` has `/run/opengl-driver/lib` in its RUNPATH and succeeds with `LD_LIBRARY_PATH` unset on my Quadro RTX 3000; H.264 and HEVC are available, while AV1 is unavailable as expected.

The same parent with the default `cudaSupport = false` has no driver RUNPATH and still exits with `Cannot load libnvidia-encode.so.1`. So the hook does fix the issue; the remaining packaging question is whether OBS should enable it by default instead of extending the wrapper.

This comment was prepared with assistance from OpenAI Codex and manually reviewed by the contributor.
