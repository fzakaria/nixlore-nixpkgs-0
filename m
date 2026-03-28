From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bats: use writeText instead of passAsFile
Date: Sat, 28 Mar 2026 16:00:59 +0000
Message-ID: <498267.c4148333331@nixpkgs.nixlore.dev>
In-Reply-To: <498267@nixpkgs.nixlore.dev>
References: <498267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498267#issuecomment-4148333331
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite ready to generally respond, but I'll take a couple bites:

> The goal of this PR is to move towards being able to enable `structuredAttrsByDefault` on `nixpkgs`, and the `tests.libraries` break (silently) when they are enabled because `passAsFile` does not work and `$<var>Path` is not set. (I'm surprised that the `bats` executable allows itself to be called without error on a file that does not exist, that seems like a footgun).

This sounded surprising to me too so I figured double checking this and reporting upstream was a good first bite. I *do* see an error status with a missing file, though it will pass on a dir that has no .bats files. I'm not familiar enough with `passAsFile` under the hood to know if that would make sense here.
```console
$ nix-build -A bats
/nix/store/v7yhldsqg9sg9ahcpav3d1xyb8lwn85a-bats-1.12.0

$ /nix/store/v7yhldsqg9sg9ahcpav3d1xyb8lwn85a-bats-1.12.0/bin/bats blah; echo $?
ERROR: Test file "/Users/abathur/work/nixpkgs/blah" does not exist.
1..1
not ok 1 bats-gather-tests

1

$ mkdir sigh
$ /nix/store/v7yhldsqg9sg9ahcpav3d1xyb8lwn85a-bats-1.12.0/bin/bats sigh; echo $?

0 tests, 0 failures

0

```
> I also noticed that if you try to call `getExe` on `bats.withLibraries [ ... ]` you get an eval warning - how would you feel about letting `withLibraries` inherit `meta.mainProgram` from `bats` itself?

That makes sense. Should it just inherit the whole meta?
