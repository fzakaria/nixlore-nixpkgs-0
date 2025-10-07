From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyzstd:_0.17.0_=E2=86=92_0.18.0?=
Date: Tue, 07 Oct 2025 23:34:39 +0000
Message-ID: <449557.c3379036425@nixpkgs.nixlore.dev>
In-Reply-To: <449557@nixpkgs.nixlore.dev>
References: <449557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449557#issuecomment-3379036425
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following are cache hits on master, so they are either regressions or flaky builds:
- mailman-web
- mailmanPackages.hyperkitty
- python313Packages.django-q2

Although the django failure is kinda suspicious looking:
```py
assert datetime.date(2025, 12, 8) == datetime.date(2025, 12, 7)
```

I don't have aarch64 hardware so I can't test the `authentik` failure on master.

I'm also struggling to test darwin, some packages seem to have an infinite loop where [the build](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/18328566962/job/52198780819) continues indefinitely:
```
python3.13-dockerflow> Could not connect to Valkey at /nix/build/nix-47615-1013997751/run/redis.sock: No such file or directory
python3.12-django-redis> Could not connect to Valkey at /nix/build/nix-47615-1013997745/run/redis.sock: No such file or directory
```
