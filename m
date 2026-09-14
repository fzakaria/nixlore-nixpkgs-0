From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-toolkit: 3.7.1 -> 3.7.1-4, fix hash mismatch
Date: Mon, 14 Sep 2026 13:57:01 +0000
Message-ID: <563218.c5665135558@nixpkgs.nixlore.dev>
In-Reply-To: <563218@nixpkgs.nixlore.dev>
References: <563218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563218#issuecomment-5665135558
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here's the hash mismacth I encountered on release-26.05:

```
$ nix-build /nix/store/4i2gs5b5i7nz1jkszr5ysk85fk3dibjw-perl5.42.0-Percona-Toolkit-3.7.1.drv
these 3 derivations will be built:
  /nix/store/xmrhkw2f9f9p5lb0bgxjl0z2g97fv82j-source.drv
  /nix/store/jdy7xyx0zyj0g2bv93s9lni1a5df14wz-Percona-Toolkit-go-bindings-3.7.1-go-modules.drv
  /nix/store/4i2gs5b5i7nz1jkszr5ysk85fk3dibjw-perl5.42.0-Percona-Toolkit-3.7.1.drv
building '/nix/store/xmrhkw2f9f9p5lb0bgxjl0z2g97fv82j-source.drv'...
structuredAttrs is enabled
exporting https://github.com/percona/percona-toolkit.git (rev v3.7.1) into /nix/store/zlw3ynj2hrm5gk5a06bqkmmxnknk90qb-source
Initialized empty Git repository in /nix/store/zlw3ynj2hrm5gk5a06bqkmmxnknk90qb-source/.git/
remote: Enumerating objects: 3613, done.
remote: Counting objects: 100% (3613/3613), done.
remote: Compressing objects: 100% (2581/2581), done.
remote: Total 3613 (delta 1164), reused 2420 (delta 898), pack-reused 0 (from 0)
Receiving objects: 100% (3613/3613), 21.85 MiB | 22.60 MiB/s, done.
Resolving deltas: 100% (1164/1164), done.
From https://github.com/percona/percona-toolkit
 * tag               v3.7.1     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Enumerating objects: 3612, done.
Counting objects: 100% (3612/3612), done.
Compressing objects: 100% (3478/3478), done.
Writing objects: 100% (3612/3612), done.
Total 3612 (delta 937), reused 2393 (delta 0), pack-reused 0 (from 0)
Enumerating objects: 3612, done.
Nothing new to pack.
error: hash mismatch in fixed-output derivation '/nix/store/xmrhkw2f9f9p5lb0bgxjl0z2g97fv82j-source.drv':
         specified: sha256-bdEc+vaWxEN5jzd1bcScBj1QV7Oz7Xn3XWeW6TvkE/E=
            got:    sha256-DKypgv6J9QxMVoKvv+5oRp85V14cVkzt+tHj5jG5arY=
error: Cannot build '/nix/store/jdy7xyx0zyj0g2bv93s9lni1a5df14wz-Percona-Toolkit-go-bindings-3.7.1-go-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6klbmyp01nk3rnsfvzywvc8b47xllmmi-Percona-Toolkit-go-bindings-3.7.1-go-modules
error: Cannot build '/nix/store/4i2gs5b5i7nz1jkszr5ysk85fk3dibjw-perl5.42.0-Percona-Toolkit-3.7.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j10ylfqinjrkhahfa7320v8qg7500g8i-perl5.42.0-Percona-Toolkit-3.7.1
error: Build failed due to failed dependency
```
