From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Fri, 16 Oct 2026 15:14:56 +0000
Message-ID: <574836.c6218570206@nixpkgs.nixlore.dev>
In-Reply-To: <574836@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#issuecomment-6218570206
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is tough.

On linux, it introduces an NPM dependency on `onnxruntime`, which I can replace with a symlink to the Nix store `onnxruntime` to prevent npm trying to download it from NuGet, but it would couple this package with `onnxruntime` major.minor: an upgrade of `onnxruntime` to `1.28` would break this build.

I'll try to come up with a better alternative, but for now I'll also test this build to see whether it even works to begin with.
