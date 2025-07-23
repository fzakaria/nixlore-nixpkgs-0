From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Wed, 23 Jul 2025 12:21:50 +0000
Message-ID: <427724.c3107755383@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3107755383
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be no gain from the reported [lower memory consumption](https://discourse.nixos.org/t/nix-2-30-0-released/66449) in Nix 2.30.

The explanation for that would be, that we don't observe lower memory consumption at all. Comparing the 10k chunks jobs for 2.29 and 2.30:

```
Nix 2.29
Available memory: 14190 MiB, free swap: 13311 MiB
Available memory: 11790 MiB, free swap: 13311 MiB
Available memory: 10534 MiB, free swap: 13311 MiB
Available memory: 8944 MiB, free swap: 13311 MiB
Available memory: 7593 MiB, free swap: 13311 MiB
Available memory: 6588 MiB, free swap: 13311 MiB
Available memory: 5905 MiB, free swap: 13311 MiB
Available memory: 4679 MiB, free swap: 13311 MiB
Available memory: 3984 MiB, free swap: 13311 MiB
Available memory: 2956 MiB, free swap: 13311 MiB
Available memory: 2066 MiB, free swap: 13311 MiB
...
Min(remainder): 1456 MB

Nix 2.30
Available memory: 14187 MiB, free swap: 13311 MiB
Available memory: 11784 MiB, free swap: 13311 MiB
Available memory: 10684 MiB, free swap: 13311 MiB
Available memory: 9213 MiB, free swap: 13311 MiB
Available memory: 7670 MiB, free swap: 13311 MiB
Available memory: 6939 MiB, free swap: 13311 MiB
Available memory: 6018 MiB, free swap: 13311 MiB
Available memory: 4999 MiB, free swap: 13311 MiB
Available memory: 4311 MiB, free swap: 13311 MiB
Available memory: 3363 MiB, free swap: 13311 MiB
Available memory: 2458 MiB, free swap: 13311 MiB
Available memory: 1333 MiB, free swap: 13311 MiB
...
Min(remainder): 1020 MB
```

The above shows the memory going down in the beginning of the eval job. This is most consistent, because the first 4 chunks start at the same time. I also reported the minimum value of free memory during the remainder of the run.

Nix 2.30 seems to take more memory, not less.
