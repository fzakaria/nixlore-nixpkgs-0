From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] Restore tt-rss
Date: Sun, 04 Jan 2026 16:03:42 +0000
Message-ID: <473074.c3708208648@nixpkgs.nixlore.dev>
In-Reply-To: <473074@nixpkgs.nixlore.dev>
References: <473074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473074#issuecomment-3708208648
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixos-release-managers can you please take a look?

Background is: TT-RSS module was removed by mistake under assumption that it will no longer be maintained. But the project instead transitioned from its original author to a community on GitHub before even 25.11 was released.

Removal of the module breaks upgrade to 25.11 for people who used it. This PR restores the module. Right now in `release-25.11` the module is defined as `mkRemovedOptionModule` that forcefully prevents any mention of it in configuration making local overrides tricky (to put it mildly).

The change simply restores the module as it was in `release-25.05` with the repo changed to the new repo on GitHub and commit bumped.
