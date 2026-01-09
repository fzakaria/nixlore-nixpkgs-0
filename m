From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-organ: init at 1.0.1
Date: Fri, 09 Jan 2026 05:10:21 +0000
Message-ID: <478131.c3727217989@nixpkgs.nixlore.dev>
In-Reply-To: <478131@nixpkgs.nixlore.dev>
References: <478131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478131#issuecomment-3727217989
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused: your nixpkgs-review result says it built socalabs-piano but the pr is for the organ. Also, for me, this does not build:
> 
> ```
> -> Fetching eval results from GitHub actions
> $ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs 68e5f9f38eb3bf4a7286644620b40907add89871:refs/nixpkgs-review/0
> $ git worktree add /home/bart/.cache/nixpkgs-review/pr-478131-1/nixpkgs 68e5f9f38eb3bf4a7286644620b40907add89871
> Preparing worktree (detached HEAD 68e5f9f38eb3)
> Updating files: 100% (50590/50590), done.
> HEAD is now at 68e5f9f38eb3 Merge 46c7bcc74d44360569aac02fda99495a9456b050 into d4815de5f5c06c5673a03eb331f26ad75ad05d71
> $ nom build --file /nix/store/d61z39b7bh0mbqqfsd0nwd7hchfblka6-nixpkgs-review-3.6.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/bart/.cache/nixpkgs-review/pr-478131-1/nixpkgs nixpkgs-overlays=/tmp/tmpi2tl_7oi' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/bart/.cache/nixpkgs-review/pr-478131-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp1zw31fhw.nix --argstr attrs-path /home/bart/.cache/nixpkgs-review/pr-478131-1/attrs.nix
> these 3 derivations will be built:
>   /nix/store/d9wabn52k1b75isna7399jq73cql8yqh-source.drv
>   /nix/store/kkxki2nm82b42xs1mh4xlmq7niwvi9jb-socalabs-organ-1.0.1.drv
>   /nix/store/riszc3i872wdfm2lvhnww73fsnwg9vn5-review-shell.drv
> source> building '/nix/store/d9wabn52k1b75isna7399jq73cql8yqh-source.drv' on 'ssh://nixBuild@builder'
> copying 0 paths
> source> structuredAttrs is enabled
> source> exporting https://github.com/FigBug/Organ.git (rev v1.0.1) into /nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source
> source> Initialized empty Git repository in /nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/.git/
> source> remote: Enumerating objects: 85, done.
> source> remote: Counting objects: 100% (85/85), done.
> source> remote: Compressing objects: 100% (82/82), done.
> source> remote: Total 85 (delta 9), reused 41 (delta 1), pack-reused 0 (from 0)
> source> Unpacking objects: 100% (85/85), 607.84 KiB | 6.54 MiB/s, done.
> source> From https://github.com/FigBug/Organ
> source>  * tag               v1.0.1     -> FETCH_HEAD
> source> Switched to a new branch 'fetchgit'
> source> refer to FETCH_HEAD as its original name refs/tags/v1.0.1
> source> Submodule 'modules/gin' (git@github.com:FigBug/Gin.git) registered for path 'modules/gin'
> source> Submodule 'modules/juce' (git@github.com:juce-framework/JUCE.git) registered for path 'modules/juce'
> source> Submodule 'modules/plugin_sdk' (git@github.com:TurnipHat/plugin_sdk.git) registered for path 'modules/plugin_sdk'
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/gin'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:FigBug/Gin.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/gin' failed
> source> Failed to clone 'modules/gin'. Retry scheduled
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/juce'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:juce-framework/JUCE.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/juce' failed
> source> Failed to clone 'modules/juce'. Retry scheduled
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/plugin_sdk'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:TurnipHat/plugin_sdk.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/plugin_sdk' failed
> source> Failed to clone 'modules/plugin_sdk'. Retry scheduled
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/gin'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:FigBug/Gin.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/gin' failed
> source> Failed to clone 'modules/gin' a second time, aborting
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/juce'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:juce-framework/JUCE.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/juce' failed
> source> Failed to clone 'modules/juce' a second time, aborting
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/plugin_sdk'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:TurnipHat/plugin_sdk.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/plugin_sdk' failed
> source> Failed to clone 'modules/plugin_sdk' a second time, aborting
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/gin'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:FigBug/Gin.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/gin' failed
> source> Failed to clone 'modules/gin'. Retry scheduled
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/juce'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:juce-framework/JUCE.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/juce' failed
> source> Failed to clone 'modules/juce'. Retry scheduled
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/plugin_sdk'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:TurnipHat/plugin_sdk.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/plugin_sdk' failed
> source> Failed to clone 'modules/plugin_sdk'. Retry scheduled
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/gin'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:FigBug/Gin.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/gin' failed
> source> Failed to clone 'modules/gin' a second time, aborting
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/juce'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:juce-framework/JUCE.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/juce' failed
> source> Failed to clone 'modules/juce' a second time, aborting
> source> Cloning into '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/plugin_sdk'...
> source> error: cannot run ssh: No such file or directory
> source> fatal: unable to fork
> source> fatal: clone of 'git@github.com:TurnipHat/plugin_sdk.git' into submodule path '/nix/store/w9ha4gmcl8fgq7a8ggb0cr37pff7frn9-source/modules/plugin_sdk' failed
> source> Failed to clone 'modules/plugin_sdk' a second time, aborting
> ```

im sorry when i built this the `src` must've gotten cached and it also must have affected nixpkgs-review as well
