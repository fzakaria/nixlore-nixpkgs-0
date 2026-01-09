From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Fri, 09 Jan 2026 09:11:34 +0000
Message-ID: <451424.r3643036343@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#pullrequestreview-3643036343
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I looked at the before/after diff again and now I only see two kinds of differences (although I did not check the full diff, it's huge):
- pname and version are split correctly
- some "new" packages appear, where they have multiple attr paths now ("aliases", but not behind allowAliases). For example `zulu21` now appears, which is the same as `zulu`. The previous `nix-env` call would have filtered out those duplicates.

The first one was the goal of this PR, I believe. To be clear: I consider the second one an improvement, because it was often unpredictable and confusing which attribute showed up and which didn't.

---

LGTM; but we should wait for the other PR, which contains the first commit, to merge first.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
