From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: disable flaky AsyncFileWriter.discard test
Date: Thu, 18 Jun 2026 12:52:47 +0000
Message-ID: <512802.r4525001249@nixpkgs.nixlore.dev>
In-Reply-To: <512802@nixpkgs.nixlore.dev>
References: <512802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512802#pullrequestreview-4525001249
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@MiniHarinn  The only error I can replicate locally is `x86_64-darwin`, which has been [broken since February](https://hydra.nixos.org/build/321272916) after a version bump. The `aarch64-linux` failures (`wangle` + its dependents) seem related to the GHA runners and [build green on Hydra](https://hydra.nixos.org/build/331456774), so I don't think they're real regressions - [logs from my run](https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/27751510579/job/82102898175).

For reference, the dep tree (red = where each platform breaks):

```mermaid
graph TD
  folly --> fizz
  folly --> wdt
  fizz --> mvfst
  fizz --> wangle
  mvfst --> fbthrift
  wangle --> fbthrift
  fbthrift --> fb303
  fb303 --> edencommon
  edencommon --> watchman
  watchman --> pywatchman
  watchman --> rs-git-fsmonitor
  classDef brk fill:#f88,stroke:#900,color:#000;
  class folly,wangle brk;
```

It's safe to approve and merge imho, we can fix the `x86_64-darwin` issue separately.

Reviewed-by: matteo-pacini <matteo-pacini@users.noreply.github.com>
