From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: 0.7.0 -> 0.7.1, modernize
Date: Wed, 20 Aug 2025 18:34:46 +0000
Message-ID: <435226.c3207598375@nixpkgs.nixlore.dev>
In-Reply-To: <435226@nixpkgs.nixlore.dev>
References: <435226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435226#issuecomment-3207598375
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, testing that further, there is something strange about the built binaries. This is all in the build shell from nixpkgs review:

```sh
~/.cache/nixpkgs-review/pr-435226 ❄️ 🧪 review-shell 
❯ ls -l results/
total 0
lrwxr-xr-x 1 dwt staff 52 Aug 20 20:24 d2-aarch64-darwin -> /nix/store/slpy64w6skk21h4ks84dz7s4dsad7z86-d2-0.7.1
lrwxr-xr-x 1 dwt staff 52 Aug 20 20:24 d2-aarch64-linux -> /nix/store/xsnszzxnwif89nywz12j481dkx9xddmg-d2-0.7.1
lrwxr-xr-x 1 dwt staff 52 Aug 20 20:24 d2-x86_64-darwin -> /nix/store/pnl9wnps2hcpwrymyyrz9lybghk0rg3w-d2-0.7.1
lrwxr-xr-x 1 dwt staff 52 Aug 20 20:24 d2-x86_64-linux -> /nix/store/wkr6y36j75fs6k0z7mpbppi9cha1bc9x-d2-0.7.1

~/.cache/nixpkgs-review/pr-435226 ❄️ 🧪 review-shell  
❯ results/d2-aarch64-darwin/bin/d2 --help
err: failed to run [/nix/store/xsnszzxnwif89nywz12j481dkx9xddmg-d2-0.7.1/bin/d2plugin-dagre info]: fork/exec /nix/store/xsnszzxnwif89nywz12j481dkx9xddmg-d2-0.7.1/bin/d2plugin-dagre: exec format error

~/.cache/nixpkgs-review/pr-435226 ❄️ 🧪 review-shell  
❯ results/d2-aarch64-darwin/bin/d2plugin-dagre --help
dagre is a directed graph layout library for JavaScript.
See https://d2lang.com/tour/dagre for more.

Flags correspond to ones found at https://github.com/dagrejs/dagre/wiki.

Flags:
      --dagre-nodesep int     number of pixels that separate nodes horizontally. (default 60)
      --dagre-edgesep int     number of pixels that separate edges horizontally. (default 20)
```

It seems the darwin build somehow points to the linux build? How is that possible?

I have the build sandbox enabled on darwin, I thought that builds shouldn't even be able to see outside of their build sandbox.
