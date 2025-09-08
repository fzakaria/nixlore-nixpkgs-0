From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 19:52:57 +0000
Message-ID: <441204.c3267726423@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3267726423
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I’m confused, so either I’m failing to convey what I meant or I misunderstand what the PR message says.

> This does not look at reverse dependencies, so will very likely in changes to hackage-packages.nix, where some packages that are still left in the set are passed `null` for their removed dependencies*.

I see that there are `null`s in `hackage-packages.nix`. My interpretation of this statement is that some packages will be left in `hackage-packages.nix` that depend on things that are in `excluded.yml`. They will be marked broken in “haskellPackages: mark previously transitively broken as broken”, but they won’t be added to `excluded.yml`. It seems to me that they should be, because they depend on packages we have given up on. Or is the idea that they might stop depending on those packages that have been dead for years?

I guess there would not be more than one additional step to reach fixed point because the transitively‐broken criterion already catches the whole tree, though. So the complete list of additional drops is already contained in your commit, assuming I understand what’s going on here fully, which I’m starting to question.
