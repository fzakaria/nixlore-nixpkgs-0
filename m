From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: `whence -S` resolve `/run/current-system` as a symlink to `/nix`
Date: Thu, 29 Oct 2026 12:49:56 +0000
Message-ID: <580497.c6497134309@nixpkgs.nixlore.dev>
In-Reply-To: <580497@nixpkgs.nixlore.dev>
References: <580497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580497#issuecomment-6497134309
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also occurs for `/run/wrappers` and `/etc/profiles/per-user/$USER/bin` in `$PATH`:
```sh
$ zsh -c 'whence -S su'
/run/wrappers/bin/su -> /run/wrappers/su
$ zsh -c 'whence -s su'
/run/wrappers/bin/su -> /run/wrappers/wrappers.FiwFHA1q8w/su
```
```sh
$ zsh -c 'whence -S zsh'
/etc/profiles/per-user/n0099/bin/zsh -> /etc/static/profiles/p/bin/zsh -> /nix/profiles/p/bin/zsh
$ zsh -c 'whence -s zsh'
/etc/profiles/per-user/n0099/bin/zsh -> /nix/store/z36vsxiinfbn47qbpf1gq1hyw2b330hd-zsh-5.9.1/bin/zsh
```

[`hash`](https://manned.org/man/zshbuiltins#:~:text=options%2E-,hash) can be used to find all commands in `$PATH`:
```sh
hash | grep -v /run/current-system/sw/bin | grep -v /etc/profiles/per-user/"$USER"/bin
```
