From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Sun, 10 May 2026 13:08:19 +0000
Message-ID: <514839.c4415362937@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4415362937
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Benchmark results (comparing `man configuration.nix | head -n 60`, since my pager displays about 60 lines at a time in a fullscreen terminal):

```
Benchmark 1: previous-man-db
  Time (mean ± σ):      34.8 ms ±   1.4 ms    [User: 43.1 ms, System: 30.7 ms]
  Range (min … max):    32.4 ms …  41.0 ms    82 runs

Benchmark 2: current-mandoc
  Time (mean ± σ):     471.6 ms ±   6.5 ms    [User: 382.7 ms, System: 88.0 ms]
  Range (min … max):   460.0 ms … 482.9 ms    30 runs

Benchmark 3: 514839-thiagokokada
  Time (mean ± σ):      71.3 ms ±   1.1 ms    [User: 65.2 ms, System: 57.4 ms]
  Range (min … max):    69.2 ms …  74.9 ms    40 runs

Benchmark 4: 514498-afh
  Time (mean ± σ):     205.0 ms ±   7.7 ms    [User: 248.7 ms, System: 70.4 ms]
  Range (min … max):   195.1 ms … 226.2 ms    30 runs

Summary
  previous-man-db ran
    2.05 ± 0.09 times faster than 514839-thiagokokada
    5.89 ± 0.32 times faster than 514498-afh
   13.56 ± 0.57 times faster than current-mandoc
```

The results are fairly representative of my actual experiences running each of them interactively: previously, the manual page opened with no perceptible delay; with this PR, the delay is barely perceptible; with afh's PR, there is a short but noticeable delay; and using mandoc, the delay is long enough to be irritating.
