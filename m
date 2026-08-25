From: "lPhiNix" <lPhiNix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLauncher: networking is completely broken
Date: Tue, 25 Aug 2026 23:07:41 +0000
Message-ID: <536972.c5418124880@nixpkgs.nixlore.dev>
In-Reply-To: <536972@nixpkgs.nixlore.dev>
References: <536972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536972#issuecomment-5418124880
X-GitHub-Login: lPhiNix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I've opened a PR for this: #556553 (atlauncher-bin: init at 3.4.41.2).

It adds a new atlauncher-bin package shipping the official prebuilt jar, since the source-built atlauncher is rejected by the ATLauncher API: the jar SHA-1 sent in the User-Agent isn't in their allow-list, so every /v2/graphql call returns HTTP 403.

Verified: the packaged jar matches the official release hash, the launcher works end-to-end (news, pack browser, Create Pack loader versions), and nixpkgs-vet passes.
Thanks!
