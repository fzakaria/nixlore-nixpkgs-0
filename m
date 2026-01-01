From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Thu, 01 Jan 2026 01:21:30 +0000
Message-ID: <475582.c3703139139@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3703139139
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw, is there a reason why we can't have these critical packages checked more often by r-ryantm?

I'm not sure if there is a reason. But even if it could be checked more often, a committer would still be required for updates that require manual changes (e.g. adding/dropping a patch, changing a dependency, etc.), so the requirement to have a committer on board still is a sound one, in my view. Doubly so for backports.

I propose the following way forward:
* In this PR, keep the version bump and the adoptions, but instead of removing knownVulnerabilities, change the message to something like "librewolf-bin lacks a committer among its maintainers to ensure prompt security updates, which is against nixpkgs policy."
* Should a committer join as a maintainer (or if an existing maintainer becomes a committer), the knownVulnerabilities marker can be removed.
