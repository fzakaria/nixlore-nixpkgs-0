From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minizinc: can't load highs
Date: Tue, 22 Sep 2026 13:11:19 +0000
Message-ID: <565821.c5777129916@nixpkgs.nixlore.dev>
In-Reply-To: <565821@nixpkgs.nixlore.dev>
References: <565821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565821#issuecomment-5777129916
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I also tried the Chuffed solver and it also returns an error (but a different one):
```
❯ nix-shell -p or-tools chuffed
❯ export MZN_SOLVER_PATH=$(readlink -f $(dirname $(which fzn-cp-sat))/../share/minizinc/solvers):$(readlink -f $(dirname $(which fzn-chuffed))/../share/minizinc/solvers):$MZN_SOLVER_PATH
❯ minizinc -m /tmp/a.mzn --solver "chuffed"
=====UNKNOWN=====
Error: error: Error occurred when executing FZN solver with command "../../../nix/store/7kvgl5lkgjiinij509dib9xrnzrgc4g2-chuffed-0.13.2/bin/fzn-chuffed /tmp/nix-shell-2314117-1339433814/nix-shell-2314953-907784172/mznfilejE6TMZ.fzn ".
```
Running it via `strace …` gives an error about a non-existing fzn file:
```
unlink("/tmp/nix-shell-2314117-1339433814/nix-shell-2314953-907784172/mznfileLoFieF.fzn") = -1 ENOENT (Aucun fichier ou dossier de ce nom)
close(3)                                = 0
brk(0x5abbf01fb000)                     = 0x5abbf01fb000
futex(0x7c937bef42c8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
getpid()                                = 2321769
exit_group(1)                           = ?
+++ exited with 1 +++
```
Not sure what's happening here… Pinging the chuffed maintener as well @jaanonim
