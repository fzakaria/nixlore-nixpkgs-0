From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Sat, 14 Nov 2026 01:04:38 +0000
Message-ID: <580724.r5900254342@nixpkgs.nixlore.dev>
In-Reply-To: <580724@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#pullrequestreview-5900254342
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Needs a rebase onto `0.40.16`, plus one inline fix for `$cmakeFlags` under `__structuredAttrs`. Moving `ollama-{cpu,cuda,rocm,vulkan}` out of `all-packages.nix` as `{ ollama }: ollama.override ...` also drops `.override { cudaArches = ...; }` / `rocmGpuTargets` (see `pkgs/by-name/README.md` on custom-arg aliases) and points `meta.position` at `ollama/package.nix`.
