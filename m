From: "clakoclast" <clakoclast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Git v3 breaking changes planning
Date: Thu, 05 Nov 2026 03:47:32 +0000
Message-ID: <567918.c6649138080@nixpkgs.nixlore.dev>
In-Reply-To: <567918@nixpkgs.nixlore.dev>
References: <567918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567918#issuecomment-6649138080
X-GitHub-Login: clakoclast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, `nix-prefetch-git` cannot deal with a git repo using sha256 object format.

This is a quick local-machine-only test to illustrate:

```
$ nix-shell -p nix-prefetch-git
$ git --version
git version 2.56.0

$ cd /tmp
$ mkdir /tmp/test-git-object-format-sha256
$ cd /tmp/test-git-object-format-sha256

$ git init --object-format=sha256
Initialized empty Git repository in /tmp/test-git-object-format-sha256/.git/

$ touch whatever
$ git add .
$ git commit -m "this is a commit in a git object format sha256 repo"
[main (root-commit) fed38ba] this is a commit in a git object format sha256 repo
 1 file changed, 0 insertions(+), 0 deletions(-)
 create mode 100644 whatever

$ nix-prefetch-git /tmp/test-git-object-format-sha256/
Initialized empty Git repository in /tmp/nix-shell-3agvijp439ghx7kfb2qc4cvr58/build-top/git-checkout-tmp-SGIVujqq/clone/.git/
fatal: mismatched algorithms: client sha1; server sha256
fatal: couldn't find remote ref fed38ba011c0b15abfab8cac5f759a8dc720230a4c702a72987fc9703504afaf
ERROR: `git fetch' failed.
This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
fatal: mismatched algorithms: client sha1; server sha256
Unable to checkout HEAD from /tmp/test-git-object-format-sha256/.
```

The most interesting line is `fatal: mismatched algorithms: client sha1; server sha256`. Looking at the Bash code, `nix-prefetch-git` first runs `git init` in a temporary folder, always making a sha1 object format repo because that is the default setting for git v2. It then tries to fetch from the target repo, which of course fails due to the object format mismatch, as the error says.

When git v3 lands, this exact error no longer appears, but (barring any backwards-compatibility mechanisms in upstream Git or in nixpkgs) `nix-prefetch-git` would `git init` sha256 object format repos and fail on sha1 object format target repos.
