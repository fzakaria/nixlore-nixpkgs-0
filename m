From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 12:45:48 +0000
Message-ID: <546382.r4797347654@nixpkgs.nixlore.dev>
In-Reply-To: <546382@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#pullrequestreview-4797347654
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general I don't like to have the behavior of a tool to change accordingly to "if I have something in my environment or not", especially without a way to force it out (or even in, because then it is difficult to test and figure out issues).


So IMO, this should be:
- A explicitly flag, e.g., `--nom`
- A opt-in environment variable, e.g., `NIXOS_REBUILD_USE_NOM=1`

It could even be both with priority (look at the environment variable if set; can be overriden by the flag), but we don't need to do it at this PR.
