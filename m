From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Wed, 28 Oct 2026 01:40:27 +0000
Message-ID: <553221.c6458365401@nixpkgs.nixlore.dev>
In-Reply-To: <553221@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#issuecomment-6458365401
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@solonovamax You’re right that with many different directories and few libraries, this PR is a bit faster. Looking into it, I added a few optimizations to #579802 that speed up this case. But the remaining difference isn’t from canonicalizing the paths one at a time, which is now within about 30 ms of the batched `realpath` at 1500 directories (after all, `realpath` has to internally canonicalize the paths one at a time). It’s from how each PR finds which directories have the libraries being linked: #579802 lists each directory once, as @RaitoBezarius asked here, while this PR checks for each library in each directory, at about 4 µs per directory and library. So it depends on how many libraries are linked. Linking a shared object with 1500 different store `-L` directories, link step only, in a VM where starting a process is slow:

| `-l` libraries | `staging` | this PR | #579802 |
|---|---|---|---|
| 0 | 5.0 s | 190 ms | 387 ms |
| 50 | 5.3 s | 738 ms | 643 ms |
| 200 | 5.5 s | 2.1 s | 1.0 s |
| 400 | 6.4 s | 4.0 s | 1.8 s |

The crossover is around 30 libraries. If your ROS links have more than that, #579802 should come out ahead there too, and timings from your setup would be welcome either way.
