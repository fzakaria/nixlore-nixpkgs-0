From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: bump elisp packages
Date: Wed, 27 Aug 2025 08:50:10 +0000
Message-ID: <435408.c3227344730@nixpkgs.nixlore.dev>
In-Reply-To: <435408@nixpkgs.nixlore.dev>
References: <435408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435408#issuecomment-3227344730
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some fixed have been made by upstreams so I did another bump.

I reproduced the commits again.

Here is the procedure I followed:

```sh
git fetch origin pull/435408/head
git checkout $(git merge-base origin/master FETCH_HEAD)
git checkout -b reproduce/pr-435408
cd pkgs/applications/editors/emacs/elisp-packages
sed -i s/master/3b3e842cce376e332b0a4606ca18a846fbc49430/ update-from-overlay
./update-from-overlay
git diff FETCH_HEAD
```
