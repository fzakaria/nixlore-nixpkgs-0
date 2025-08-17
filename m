From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ansible-compat: 25.8.0 -> 25.8.1
Date: Sun, 17 Aug 2025 23:48:07 +0000
Message-ID: <434250.c3194734837@nixpkgs.nixlore.dev>
In-Reply-To: <434250@nixpkgs.nixlore.dev>
References: <434250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434250#issuecomment-3194734837
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Closes: #434027

This is a temporary fix and hash mismatches as reported in #434027 will bubble up again and again.
Please come up with a proper fix sooner rather than later.

The actual underlying issue for this is #84312. Two easy ways to fix this is setting either `forceFetchGit = true;` (b94c2d8677ba7fee4dde51a6a6eb937ed20a5d6b) or `postFetch = "rm -f $out/.git_archival.txt";` (54dfcae99bb8e57ae46c43e81607315e8228bd04) in `fetchFromGitHub`.
