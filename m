From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: pURL implementation (#421125)"
Date: Sun, 19 Oct 2025 19:04:45 +0000
Message-ID: <453322.c3419883677@nixpkgs.nixlore.dev>
In-Reply-To: <453322@nixpkgs.nixlore.dev>
References: <453322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453322#issuecomment-3419883677
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this to unbreak the various issues we have with meta depending on src. To clarify my comment on the other PR: I understand this will be necessary, but we will need better tooling to make such a change with confidence.

For me that means:
- We need to eval more packages than just those build on hydra.
- We need to eval and diff meta.

Once we do this, we can much better judge the impact of such a change. We can then tell whether it was just these 1-2 broken packages - or whether there were a lot more elsewhere.

I don't have an immediate solution for you, but the above two things have been on my list for a while and I have been thinking about them.
