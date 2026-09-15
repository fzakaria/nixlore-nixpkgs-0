From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitolite: add declarative configuration support
Date: Tue, 15 Sep 2026 17:46:13 +0000
Message-ID: <522345.c5685161138@nixpkgs.nixlore.dev>
In-Reply-To: <522345@nixpkgs.nixlore.dev>
References: <522345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522345#issuecomment-5685161138
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using this (which I find much more practical than the admin repo). It seems to cover everything. 


One issue I've had is when moving my repo-specific hooks. I updated   my `extraGitoliteRc` with

`    $RC{LOCAL_CODE} =  "${pkgs.gitolite-hooks}"; # gitolite-hooks is a package containing my custom hooks`

this caused issues because I think `gitolite compile` from gitolite-init tries to add files to that LOCAL_CODE/local/repo-specific.

```
 gitolite-init-start[198729]: + cp /nix/store/l8a4xxxcvfxjj6515ks9akxqcnjq42qi-gitolite-keydir/teto.pub .gitolite/keydir/
 gitolite-init-start[198729]: + gitolite compile
 gitolite-init-start[198729]: + gitolite trigger POST_COMPILE
 gitolite-init-start[198881]:  FATAL: FATAL: open /nix/store/pr0nvfskd0155avkxq8ic6pa8c5nc3fl-repo-specific/hooks/multi-hook-driver.197605 failed: Read-only file system
 systemd[1]: gitolite-init.service: Main process exited, code=exited, status=25/n/a
```

to work around I added `$RC{MULTI_HOOK_DRIVER} = "${config.services.gitolite.dataDir}/.gitolite/multi-hook-driver";` to `extraGitoliteRc` (since it is read before https://github.com/sitaramc/gitolite/blob/782b05fece05e10f21ce2ed0ba308a8e23f151c2/src/triggers/repo-specific-hooks#L24). I believe we could make this the default but it can be done later.
