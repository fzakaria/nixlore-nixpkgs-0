From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 19:25:27 +0000
Message-ID: <543008.rc3605638392@nixpkgs.nixlore.dev>
In-Reply-To: <543008.rc3605174005@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev> <543008.rc3605174005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#discussion_r3605638392
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-qtm3Sdn8V5if0UPYTXlJiCiti+LQFXzZ6PbB9YS85tI=";
> +  };
> +
> +  cargoHash = "sha256-QW4CaseTLYNvOiMC4DctFnTfXaww/uXFd+zIpLrKbJ0=";
> +
> +  env = {
> +    NPC_REV = finalAttrs.src.rev;
> +    GIT_BIN = lib.getExe git;

Okay, I'm not managing to reproduce the problem with git v2.49.0 either. Specifically, I've just run the following and didn't see any issues:
```
( set -euo pipefail; git () { /nix/store/lchj5sfm6yyhv5jhahh5xr2fg239218r-git-2.49.0/bin/git "$@"; }; d="$(mktemp -d)"; git clone --mirror --filter=tree:0 https://github.com/NixOS/nixpkgs.git "$d"; cd "$d"; for (( n=0; n<20; n++ )); do git fetch --no-show-forced-updates; done )
```
So I don't think we can conclude anything from my testing other than there's some environmental factor at play :(
