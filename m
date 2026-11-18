From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libksba: enable strictDeps, structuredAttrs, add pkgConfigModules and testMetaPkgConfig
Date: Wed, 18 Nov 2026 22:24:36 +0000
Message-ID: <589935.c6993406143@nixpkgs.nixlore.dev>
In-Reply-To: <589935@nixpkgs.nixlore.dev>
References: <589935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589935#issuecomment-6993406143
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CA hashes did not match. It embeds build time info, block device info, and store path info.

How do you compute the CA hashes? They were equal for me (on master):

```
$ nix-build -A libksba.all -o before
[cherry-pick the commits]
$ nix-build -A libksba.all -o after
$ nix store make-content-addressed before/
rewrote '/nix/store/7q8k6w16yw1ifp4xmm942245ifsj76jl-libksba-1.8.1' to '/nix/store/savbhj5nfap549hz5lsga96jam4ymq9a-libksba-1.8.1'
$ nix store make-content-addressed after/
rewrote '/nix/store/vwr4g131as3552pr2jy4kfwripi9fmq5-libksba-1.8.1' to '/nix/store/savbhj5nfap549hz5lsga96jam4ymq9a-libksba-1.8.1'
$ nix store make-content-addressed before-dev/
rewrote '/nix/store/n127y889kb598d3ri4yf0phbvg6l4ciw-libksba-1.8.1-dev' to '/nix/store/5pdxdgscmz1bc0aywgrgk51hxgyjjqwp-libksba-1.8.1-dev'
$ nix store make-content-addressed after-dev/
rewrote '/nix/store/nh4cd08jalb7hj8sxdzwpa52vsjqc099-libksba-1.8.1-dev' to '/nix/store/5pdxdgscmz1bc0aywgrgk51hxgyjjqwp-libksba-1.8.1-dev'
$ nix store make-content-addressed before-info/
rewrote '/nix/store/dzqxld3bc4lbzp8xh0zi4jax8ygazjxz-libksba-1.8.1-info' to '/nix/store/cfg8jsyqgzs3xrca9a1cr8bnmpibsy5z-libksba-1.8.1-info'
$ nix store make-content-addressed after-info/
rewrote '/nix/store/2g0k25sxfzbhkhx8ymsps13cxnlgmjvl-libksba-1.8.1-info' to '/nix/store/cfg8jsyqgzs3xrca9a1cr8bnmpibsy5z-libksba-1.8.1-info'
```
