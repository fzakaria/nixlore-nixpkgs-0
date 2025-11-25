From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Tue, 25 Nov 2025 15:34:25 +0000
Message-ID: <464392.c3576269397@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3576269397
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is also reproducible in Hydra with our tests. Last successful test: https://hydra.nixos.org/build/314090393 First failing test: https://hydra.nixos.org/build/314145796
> > So far, this narrowed the bisect between `117cc7f94e8072499b0a7aa4c52084fa4e11cc9b` and `050e09e091117c3d7328c7b2b7b577492c43c134`. At the moment, I'm in the middle of building the test for `6672824c7a1399883ec05cebf35acd2ef0192d38`.
> > Again, my main slowdown here is compiling the world. :/
> 
> Is there an easy way to help you with this? I could help bisecting, but I just don't know where to start. Is there a flake that I could use to run the cosmic-tests and see if they fail?

Since I can reproduce with our VM tests, I am building the `nixosTests.cosmic` attribute and its status depends on what `git-bisect` gets. Following is my bisect log:
```
$ git bisect log
git bisect start
# status: waiting for both good and bad commits
# bad: [d021d06d5767c3eab8dc1b54cebee355528e18ff] amazon-q-cli: 1.19.6 -> 1.19.7 (#464182)
git bisect bad d021d06d5767c3eab8dc1b54cebee355528e18ff
# status: waiting for good commit(s), bad commit known
# good: [89c2b2330e733d6cdb5eae7b899326930c2c0648] olympus-unwrapped: 25.11.09.03 -> 25.11.15.08 (#462727)
git bisect good 89c2b2330e733d6cdb5eae7b899326930c2c0648
# good: [e0b9313a072cd5828f0a6456d8b738afeab7d3f8] tor-browser: set ffmpeg to version 7 (#463692)
git bisect good e0b9313a072cd5828f0a6456d8b738afeab7d3f8
# bad: [5a2983b62b3767905c05c958204ec3e2c8a6ebee] Merge master into staging-next
git bisect bad 5a2983b62b3767905c05c958204ec3e2c8a6ebee
# good: [3cd2a574e8b848b51b5491b9d0e158cd60b305d4] rsop: 0.8.0 -> 0.9.1 (#463926)
git bisect good 3cd2a574e8b848b51b5491b9d0e158cd60b305d4
# bad: [7f6e1d5d5957ba3221dc34d481a320c021572cd4] protobuf: add version alignment hint
git bisect bad 7f6e1d5d5957ba3221dc34d481a320c021572cd4
# bad: [77d71bdbf6c2d763af49f13cf644342d2930436e] curl: 8.16.0 -> 8.17.0 (#458808)
git bisect bad 77d71bdbf6c2d763af49f13cf644342d2930436e
# bad: [abedfe508203fa23a2b13df7d6918c8d715a8ec8] Merge staging-next into staging
git bisect bad abedfe508203fa23a2b13df7d6918c8d715a8ec8
# bad: [5846f8057b5908d4b4b6bf38814f0a7adea6746d] Merge staging-next into staging
git bisect bad 5846f8057b5908d4b4b6bf38814f0a7adea6746d
# good: [6672824c7a1399883ec05cebf35acd2ef0192d38] dav1d: 1.5.1 -> 1.5.2 (#457539)
git bisect good 6672824c7a1399883ec05cebf35acd2ef0192d38
```

In my case, I started with `89c2b2330e733d6cdb5eae7b899326930c2c0648` as the good commit since that's the last NixOS generation on my laptop with a working COSMIC session. Though, you can do the same (I don't recommend it because it really is very compute+time intensive) for `117cc7f94e8072499b0a7aa4c52084fa4e11cc9b`.

Following is a pointer:
```
$ git bisect start
status: waiting for both good and bad commits

# taking SHA from the last successful job for `nixosTests.cosmic`
# https://hydra.nixos.org/build/314090393
$ git bisect good 117cc7f94e8072499b0a7aa4c52084fa4e11cc9b
status: waiting for bad commit, 1 good commit known

# taking SHA from the first failed job for `nixosTests.cosmic`
# https://hydra.nixos.org/build/314145796
$ git bisect bad 050e09e091117c3d7328c7b2b7b577492c43c134
Bisecting: 546 revisions left to test after this (roughly 9 steps)
[619ffab529670a2b3530d7f8406c9073f250708b] neocmakelsp: 0.8.26 -> 0.9.0

# repeat until you get to the offending commit and replace `rev=.*#` with whatever hash `git-bisect` gets back with
$ rm -f result*
$ nix build --max-jobs 5 github:nixos/nixpkgs?rev=619ffab529670a2b3530d7f8406c9073f250708b#nixosTests.cosmic 1>/dev/null 2>&1 || true
$ if [[ -L ./result ]]; then git bisect good; else git bisect bad; fi
```
