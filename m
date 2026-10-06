From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2: Drop unneeded `vim` build input
Date: Tue, 06 Oct 2026 20:31:36 +0000
Message-ID: <570311.c6024897600@nixpkgs.nixlore.dev>
In-Reply-To: <570311@nixpkgs.nixlore.dev>
References: <570311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570311#issuecomment-6024897600
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a leftover neuron fire and figured it out.

It ***was*** [not actually really] required.

Why? What's up with the weird phrasing?

*Vim* isn't required. `xxd` *was* required!

```
 $ nix-locate bin/xxd | grep ^vim
vim-full.xxd                                     16,112 x /nix/store/87kg4jwbq17jb3j5wncyhzmff7l4ga0k-vim-full-9.1.1401-xxd/bin/xxd
vim.xxd                                          22,616 x /nix/store/158s805sbka8vv2mwf34kjwmz7inr67m-vim-9.1.1401-xxd/bin/xxd
```

Starting near version `2.14.4`, the `xxd` dependency was removed and the generated files pre-baked in the repo.

 - The merge/squashed commit:
   - https://github.com/grame-cncm/faust/commit/deb0e3a611ec1beb029bfe66d872f7248b1df524
 - The relevant commit:
   - https://github.com/grame-cncm/faust/commit/5e1d9e5a83cb1a486c971a8e9f6a5c4f6e69f04b

*If* `xxd` was still required, using one of the `xxd` packages (did not exist at the time I believe?) could have handled the dependency now.

```
~/.../faust2/faust $ nix-locate --regex 'bin/xxd$' | grep -Ev '(^vim)|box\.out'
unixtools.xxd.out                                     0 s /nix/store/zw4cxd8454p535xba1rpnx5xmrf3fvgb-xxd-tinyxxd-1.3.7/bin/xxd
tinyxxd.out                                           0 s /nix/store/s79p9a0g83askxqsq601lwh3464ps0hm-tinyxxd-1.3.7/bin/xxd
```
