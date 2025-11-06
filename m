From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: needs to be build locally when config.rocmSupport is enabled
Date: Thu, 06 Nov 2025 14:38:03 +0000
Message-ID: <459100.c3497558743@nixpkgs.nixlore.dev>
In-Reply-To: <459100@nixpkgs.nixlore.dev>
References: <459100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459100#issuecomment-3497558743
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hoped it would be covered by [#446976](https://github.com/NixOS/nixpkgs/pull/446976).

ROCm is definitely in the cache, I think the reason that Firefox is not built is because the variation of Firefox with `onnxruntime.override { rocmSupport = true; }` is not evaluated.

I am not sure but it seems adding the package to `release-cuda.nix` force it being evaluated/built as like `config.nixpkgs.cudaSupport = true`, so this is why it works there?

https://github.com/NixOS/nixpkgs/blob/8d5a0bb193d278c635d9031db75f38919dab0af8/pkgs/top-level/release-cuda.nix#L68-L69
