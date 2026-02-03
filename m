From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate: 1.2.0 -> 1.4.2
Date: Tue, 03 Feb 2026 13:08:18 +0000
Message-ID: <477365.c3841217942@nixpkgs.nixlore.dev>
In-Reply-To: <477365@nixpkgs.nixlore.dev>
References: <477365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477365#issuecomment-3841217942
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard procedure for reviewing PRs, that target staging, is to cherry-pick its commits to master. There are too many rebuilds, it doesn't really make sense to target master

```sh
# checkout pr (I prefer to use git-extras)
git pr 477365 upstream
# get commit hash 
git log -1
# then just cherry-pick it on master
git reset --hard upstream/master
git cherry-pick commit-sha
# and you can review PR as usual 
nix-build -A curl-impersonate
```
