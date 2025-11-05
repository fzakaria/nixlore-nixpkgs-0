From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-scatter: init at 2.1.2
Date: Wed, 05 Nov 2025 18:25:13 +0000
Message-ID: <426378.c3492716499@nixpkgs.nixlore.dev>
In-Reply-To: <426378@nixpkgs.nixlore.dev>
References: <426378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426378#issuecomment-3492716499
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker ping :)

I think I've addressed all your feedback. I've also tested the package as follows (this is from their README):

```
❯ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure --expr 'with import ./. {}; python3.withPackages (ps: with ps; [ (pytorch-scatter.override { torch = torchWithCuda; }) ])'
❯ python3
Python 3.13.7 (main, Aug 14 2025, 11:12:11) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from torch_scatter import scatter_max
>>> import torch
>>> torch.cuda.is_available()
True
>>> src = torch.tensor([[2, 0, 1, 4, 3], [0, 2, 1, 3, 4]])
>>> index = torch.tensor([[4, 5, 4, 2, 3], [0, 0, 2, 2, 1]])
>>> out, argmax = scatter_max(src, index, dim=-1)
>>> out
tensor([[0, 0, 4, 3, 2, 0],
        [2, 4, 3, 0, 0, 0]])
```
