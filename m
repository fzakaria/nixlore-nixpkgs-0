From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: don't prevent a degraded pool machine from booting
Date: Thu, 04 Jun 2026 20:44:55 +0000
Message-ID: <497025.r4431334140@nixpkgs.nixlore.dev>
In-Reply-To: <497025@nixpkgs.nixlore.dev>
References: <497025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497025#pullrequestreview-4431334140
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just reviewed the logic around your suggested change. My reading of it indicates that DEGRADED already does not block boot, but that it will delay the import by 60s. There's even a comment to support that

```sh
  for _ in $(seq 1 60); do
    poolReady "${pool}" && poolImport "${pool}" && break
    sleep 1
  done
  poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
```

This PR will short-circuit the waiting, meaning the system could boot degraded just because a drive was too slow to initialize. I think then this could actually make things *worse* for users, since once the pool is imported and booted you're likely past the point of needing to rebuild the array.

What motivated you to make this suggestion, given the above?
