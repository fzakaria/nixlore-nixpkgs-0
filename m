From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-bin-17: update for CVE-2026-114938
Date: Thu, 19 Nov 2026 21:25:20 +0000
Message-ID: <590084.c7022644223@nixpkgs.nixlore.dev>
In-Reply-To: <590084@nixpkgs.nixlore.dev>
References: <590084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590084#issuecomment-7022644223
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, in your nixpkgs checkout you can execute the commands the bot posted.

Thanks again, @FliegendeWurst!

Here are the complete steps that I ran, with `upstream` as the NixOS remote.

```shell
git fetch upstream release-26.05
git worktree add -d .worktree/backport-590084-to-release-26.05 upstream/release-26.05
cd .worktree/backport-590084-to-release-26.05
git switch --create backport-590084-to-release-26.05
git cherry-pick -x 811dd13bc61cbd5d50b6141ac675593ec1c282f5
```

Resolve the conflict in `pkgs/development/compilers/temurin-bin/sources.json`.

```shell
# Keep the incoming side (17.0.21.1+2) in both conflict blocks,
# then remove the conflict markers.
git restore --staged --worktree pkgs/development/compilers/temurin-bin/generate-sources.py
git add pkgs/development/compilers/temurin-bin/sources.json
git cherry-pick --continue
```

Pushed and opened the PR.

```shell
git push --set-upstream origin backport-590084-to-release-26.05
gh pr create --repo NixOS/nixpkgs --base release-26.05 --head sheeeng:backport-590084-to-release-26.05
```

Note that the `generate-sources.py` change was dropped on purpose, as recommended.
