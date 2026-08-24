From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Mon, 24 Aug 2026 22:19:10 +0000
Message-ID: <552662.c5402221451@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5402221451
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does ShellCheck think anout the changed `builder.sh`?

My personal settings for shellcheck always enforce consistent braces for variables, so there's a lot of spam about that (but that isn't the styie in nixpkgs in my experience). Other than that, mostly complaints about unassigned variables (which are sourced from `$NIX_ATTRS_SH_FILE`, but it doesn't know that).

It does suggest that we may split `$curlOpts` and `$NIX_CURL_FLAGS` in a more robust way.

Independent of ShellCheck I did also see that I need to expand `${hashedMirrors[@]}` now that it's an array. I'll update this PR with that and your other suggestions (including whether you want me do do the curl opts splitting), probably tomorrow.
