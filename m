From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Thu, 04 Sep 2025 09:36:08 +0000
Message-ID: <439791.c3252815871@nixpkgs.nixlore.dev>
In-Reply-To: <439791@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#issuecomment-3252815871
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While running the nix run command you posted

```
nix run --impure --expr 'with import ./. {}; jupyter-console.withSingleKernel ((coq-kernel.override { coq = coq_8_20; }).definitionWithPackages (with coqPackages_8_20; [bignums stdlib]))'
```

I noticed that it's pulling in rocq 9.0, which is different from the override. I think comes from [kernel.nix](https://github.com/codedownio/nixpkgs/blob/7074e21d81aa0a9e69760689dee1f95251a94cf8/pkgs/applications/editors/jupyter-kernels/coq/kernel.nix#L25-L27) which does [not get the override](https://github.com/codedownio/nixpkgs/blob/7074e21d81aa0a9e69760689dee1f95251a94cf8/pkgs/applications/editors/jupyter-kernels/coq/default.nix#L25-L27). You have not touched this, so it is a bit orthogonal to this PR, but I wonder if the version mismatch may cause some trouble?
