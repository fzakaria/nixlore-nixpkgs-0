From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Fri, 10 Apr 2026 21:07:27 +0000
Message-ID: <428742.rc3066745395@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3066745395
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> +    popd
> +
> +    yarn --cwd app/node_modules/desktop-notifications run install
> +
> +    # use git from nixpkgs instead of an automatically downloaded one by dugite
> +    echo > app/node_modules/dugite/script/download-git.js
> +    cp -r ${git} app/node_modules/dugite/git
> +    chmod -R +w app/node_modules/dugite/git

```suggestion
    makeWrapper ${lib.getExe git} app/node_modules/dugite/git/bin/git \
      --prefix PATH : ${lib.makeBinPath [ git-lfs ]}
```

Fix the problem of `git lfs` not found and also save space.
