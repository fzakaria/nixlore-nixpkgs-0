From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 22 Dec 2025 19:12:42 +0000
Message-ID: <470774.c3683774114@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3683774114
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another update of the `brokenPlugins` url to use `im_` & a new snapshot. Also possible we are running into the problem in #473384, but for my tests the hash seems to be stable for now, we'll have to see.

> Directory /build/tmp creation was not successful for an unknown reason

That's the same issue I also ended up seeing in the nixpkgs-review-gha builds and the one [I had locally with the previous PR](https://github.com/NixOS/nixpkgs/pull/402057#pullrequestreview-2836452311).

However this PR builds just fine for me, including with nixpkgs-review (see below). This has to be something cursed related to the setup of the build machines, but what...?

I tried a few things to reproduce, but no luck so far. Unless anybody has a different idea I will try patching out that `mkdir` directive from the Ant build file and just hope it works.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470774`
Commit: `44d6a7f5ad96047646664e59c658cc6fff4cd9d8`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.idea-oss
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.pycharm-oss
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
