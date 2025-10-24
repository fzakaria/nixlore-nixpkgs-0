From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos-rebuild-ng: support using nix-output-monitor
Date: Fri, 24 Oct 2025 22:38:23 +0000
Message-ID: <455383.r3379106381@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383#pullrequestreview-3379106381
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Did just a very high look at this, but there is a bunch of controversial changes:

- It seems that now this always run the reexec code, while the original version this is conditionally enabled on purpose (we disable this if the user runs `nixos-rebuild-ng` standalone, i.e., not as part of NixOS, because reexec can do the wrong thing in those cases)
- There is some undocumented changes in behavior, like printing help instead of the manpage
- Hardcoding binary names to be patched later. This seems bad because we will need to update the patch every time we need to add a new executable
- Not sure why we need to split the package in 3 files? I like the split between tests and the main package, but anything else seems unnecessary

In general this PR just seems to be trying to many things at once. To get it to a mergeable state I would recommend trying to focus in either introducing `nix-output-monitor` or refactoring the code. But even them I would prefer for us to talk before doing bigger refactoring, there is a reason a few things are the way they are.
