From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] bookstack: 24.12.1 -> 25.07.2; nixosTests.bookstack: init; nixos/bookstack: refactor and update
Date: Tue, 02 Sep 2025 04:43:40 +0000
Message-ID: <438927.c3243760622@nixpkgs.nixlore.dev>
In-Reply-To: <438927@nixpkgs.nixlore.dev>
References: <438927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438927#issuecomment-3243760622
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the `postInstall` section of the new package definition vs the `installPhase` section of the old definition, a few extra entries have been made which would need to be specifically tested out. In general, I do not expect this to be a major issue, except maybe for `bootstrap/cache` which is not created by the old module, but it would be good to actually test it out before committing. I don't expect it to be a big change, but better be safe than sorry given this is the stable branch we are talking about.
