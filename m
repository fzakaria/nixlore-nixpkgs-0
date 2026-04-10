From: "anttiharju" <anttiharju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] action-validator: 0.8.0 -> 0.9.0
Date: Fri, 10 Apr 2026 14:18:37 +0000
Message-ID: <508416.c4224397360@nixpkgs.nixlore.dev>
In-Reply-To: <508416@nixpkgs.nixlore.dev>
References: <508416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508416#issuecomment-4224397360
X-GitHub-Login: anttiharju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Git can still provide reproducibility with a `.git` directory, it is just it needs to take extra care. There is a reason `leaveDotGit` exists.
> 
> I would strong prefer us to try to keep tests enabled since this ensures the package is working correctly. If possible either disable the tests that depend on git or use `leaveDotGit` to keep the `.git` directory in `src` (the main issue with `leaveDotGit` is that it increases the `src` size because it needs to clone the repo instead of extracting an archive).

Hi @thiagokokada, thank you for the quick and proper review.

Tried using `leaveDotGit`, but it appeared ineffectual. Searched other `package.nix` files about it and found a `git init` pattern combined with `preCheck`/`postCheck`. With this tests pass consistently so I believe it is satisfactory. I think we will even avoid increasing the `src` size with it.
