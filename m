From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Thu, 24 Jul 2025 18:12:00 +0000
Message-ID: <427724.c3114392727@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3114392727
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

| Eval  | Lix 2.91 | Lix 2.92 | Lix 2.93 | Nix 2.24 | Nix 2.28 | Nix 2.29 | Nix 2.30 |
|-------|----------|----------|----------|----------|----------|----------|----------|
| 6000  | 4:32     | 3:31     | 3:40     | 3:58     | 3:58     | 3:58     | 2:58     |
| 8000  | 3:32     | 3:26     | 3:37     | 4:11     | 3:59     | 4:00     | 2:59     |
| 10000 | 4:26     | 3:56     | 5:10     | 4:06     | 3:44     | 4:06     | 3:14     |
| 12000 | 9:20     | 10+      | 10+      | 4:01     | 3:48     | 4:04     | 2:57     |
| 14000 | 10+      | 10+      | 10+      | 8:26     | 6:26     | 8:43     | 3:05     |
| 16000 | 10+      | 10+      | 10+      | 10+      | 5:35     | 5:45     | 3:01     |

That looks much better. Nix 2.30 seems to be able to take fewer memory indeed and allow higher `chunkSize`. There doesn't seem to be an improvement in performance with higher chunk sizes, though. Although, I'd probably need to run with even higher chunkSizes for Nix 2.30, too, to see how that goes.

But, there is an improvement with Nix 2.30, so that's pretty cool.

Also, **if** we want to run with Lix as well, then we need to lower the chunk size a bit, because it appears it started swapping with 10k once already. Lowering chunk size would not have a negative effect for Nix 2.30, though, so no problem.

---

Memory consumption from the logs can't be compared well, because in the case of Nix 2.30 the later chunks start much quicker, thus it's not comparable. The data clearly shows improvement with higher chunkSizes, though.
