From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Thu, 16 Apr 2026 11:39:06 +0000
Message-ID: <510357.c4259753813@nixpkgs.nixlore.dev>
In-Reply-To: <510357@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#issuecomment-4259753813
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixpkgs-review` now reports all-green, but for some reason its logs contain this error:
```
env> pkgs.buildEnv error: not a directory: `/nix/store/dd4rmsfmbwfvipayc47ccv7p1dqljbvb-vimplugin-alchemist.vim-3.5.0-unstable-2023-09-01/.github/ISSUE_TEMPLATE'
error: Cannot build '/nix/store/622v7rnqff1bgb0nl3yq3j4q3lvkr2vh-env.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/jpvg6c80z83ahlx4hig1y6dam72n7w0j-env
       Last 25 log lines:
```
This is coming from `alchemist.vim` plugin, which was not updated. 
I suppose this is not critical and was present before the patch.

However, I am still curious where is this coming from.
1.  `nix build .#vimPlugins.alchemist-vim` works without errors.
2. Also, the error message is a bit cryptic. What is the problem with `ISSUE_TEMPLATE` to not be a directory? The code in nixpkgs never reference this path in vimPlugins...
