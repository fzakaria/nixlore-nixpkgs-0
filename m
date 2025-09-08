From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: 4.1.2 -> 4.2.0
Date: Mon, 08 Sep 2025 18:20:58 +0000
Message-ID: <441268.c3267412663@nixpkgs.nixlore.dev>
In-Reply-To: <441268@nixpkgs.nixlore.dev>
References: <441268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441268#issuecomment-3267412663
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    near 100% increase in diffing speed.

```bash
hyperfine --warmup 10 --shell none "nvd diff /nix/var/nix/profiles/system-1025-link /run/current-system" "./target/release/dix /nix/var/nix/profiles/system-1025-link /run/current-system"
Benchmark 1: nvd diff /nix/var/nix/profiles/system-1025-link /run/current-system
  Time (mean ± σ):     774.7 ms ±  18.2 ms    [User: 404.0 ms, System: 93.9 ms]
  Range (min … max):   743.4 ms … 810.5 ms    10 runs

Benchmark 2: ./target/release/dix /nix/var/nix/profiles/system-1025-link /run/current-system
  Time (mean ± σ):      40.8 ms ±   1.1 ms    [User: 55.8 ms, System: 18.2 ms]
  Range (min … max):    38.6 ms …  44.8 ms    74 runs

Summary
  ./target/release/dix /nix/var/nix/profiles/system-1025-link /run/current-system ran
   19.01 ± 0.69 times faster than nvd diff /nix/var/nix/profiles/system-1025-link /run/current-system
   ```
   over 1800% increase in diffing speed. :D
