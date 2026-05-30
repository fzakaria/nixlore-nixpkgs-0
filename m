From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.10.0 -> 0.12.0
Date: Sat, 30 May 2026 09:43:10 +0000
Message-ID: <525531.c4582447784@nixpkgs.nixlore.dev>
In-Reply-To: <525531@nixpkgs.nixlore.dev>
References: <525531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525531#issuecomment-4582447784
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My default test to just curl something broke. It reports an error and just hangs.
```
[nix-shell:~/.cache/nixpkgs-review/pr-525531-1]$ ./results/oniux-x86_64-linux/bin/oniux curl -sSf https://check.torproject.org/api/ip
2026-05-30T09:06:52.283641Z ERROR oniux: No such file or directory (os error 2) at path "/tmp/nix-shell-1167128-1069373099/.tmpzhdZDO"
```
Related to <https://gitlab.torproject.org/tpo/core/oniux/-/commit/38ebd224be380bcf4be4b7698671366f948d697c>, because it works when I pass `--no-private-tmp`.
```
[nix-shell:~/.cache/nixpkgs-review/pr-525531-1]$ ./results/oniux-x86_64-linux/bin/oniux --no-private-tmp curl -sSf https://check.torproject.org/api/ip | jq -e ".IsTor == true"
true
```
It also works when I use the binary outside the nixpkgs-review shell environment.
```
# INSIDE
[nix-shell:~/.cache/nixpkgs-review/pr-525531-1]$ realpath ./results/oniux-x86_64-linux/bin/oniux
/nix/store/dxp1vahakf83ax8p5i9n5j0537pyhjgq-oniux-0.11.0/bin/oniux

# OUTSIDE (just my normal user shell)
% /nix/store/dxp1vahakf83ax8p5i9n5j0537pyhjgq-oniux-0.11.0/bin/oniux curl -sSf https://check.torproject.org/api/ip | jq -e ".IsTor == true"
true
```
Checking out the nixpkgs commit and spawning a nix-shell also works.
```
% git checkout 2dd93ae3402f3ef06eb446636a27e72310ecbf41
HEAD is now at 2dd93ae3402f oniux: 0.10.0 -> 0.11.0
% nix shell .#oniux
% which oniux
/nix/store/dxp1vahakf83ax8p5i9n5j0537pyhjgq-oniux-0.11.0/bin/oniux
% oniux curl -sSf https://check.torproject.org/api/ip | jq -e ".IsTor == true"
true
```
Maybe some weirdness with nixpkgs-review shell?
