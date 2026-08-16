From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains.*: move pkgs to by-name
Date: Sun, 16 Aug 2026 15:39:40 +0000
Message-ID: <551369.rc3792124888@nixpkgs.nixlore.dev>
In-Reply-To: <551369.patch.e76f845b53b2@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev> <551369.patch.e76f845b53b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369#discussion_r3792124888
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -93,6 +93,11 @@
>    Additionally, the kernel module tree used inside the VM has been split out of the `kernel` argument into a new `kernelModules` argument (defaulting to `kernel`).
>    Callers that overrode `kernel` with a module tree (e.g. from `pkgs.aggregateModules`) to make extra modules available must now pass it via `kernelModules` instead, keeping `kernel` pointing at a bootable kernel derivation.
>  
> +- The JetBrains IDEs have all been moved to the top-level:
> +  - `jetbrains.idea` and `jetbrains.idea-oss` have been renamed to `intellij-idea` and `intellij-idea-oss` respectively.
> +  - MPS and Gateway require a `jetbrains-` prefix (e.g. `jetbrains.mps` -> `jetbrains-mps`).
> +  - All other IDEs have directly moved to the top-level with no prefix  (e.g. `jetbrains.pycharm` -> `pycharm`).

Maybe worth mentioning what hasn't moved yet? E.g.,

```markdown
  - `jetbrains.plugins` remains unchanged for now.
```
