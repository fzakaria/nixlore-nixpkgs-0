From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: reduce test compilation resource usage
Date: Sat, 12 Sep 2026 15:57:03 +0000
Message-ID: <560081.c5646987873@nixpkgs.nixlore.dev>
In-Reply-To: <560081@nixpkgs.nixlore.dev>
References: <560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560081#issuecomment-5646987873
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profiling:

- build: `nix-store --realise` with substitutions disabled during realization
- isolation: dedicated Nix store/build directory on the data volume
- scheduling: `max-jobs = 1`, `cores = 8`; direct references prefetched before the timed build
- quiet start: load1 `0.67`
- elapsed: `6,441,817 ms` (1h 47m 21.817s)
- check phase: 56m 33s
- tests: **4,067 passed, 84 skipped**
- peak system memory used: 29,542,432 KiB (~28.2 GiB)
- peak swap used: 4,194,300 KiB (~4.0 GiB)
- peak load1: `9.0`
- kernel log during build: no entries
- output: `/nix/store/2b5dgfnxv8pqpxsx4grpk3i4sr9d0xc4-rustfs-1.0.0-rc.5`
- output NAR: `sha256:0hrg7w5hlbckdsvz4009jgzc0kpj31s9ar5brlhhlbiy1wkq7vhn`, 602,349,968 bytes
