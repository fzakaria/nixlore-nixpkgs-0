From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coloquinte: 0.3.1 -> 0.4.3
Date: Thu, 08 Jan 2026 09:04:44 +0000
Message-ID: <477801.c3722897271@nixpkgs.nixlore.dev>
In-Reply-To: <477801@nixpkgs.nixlore.dev>
References: <477801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477801#issuecomment-3722897271
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated because it fails as a dependency of my lemon-graph PR at
https://github.com/NixOS/nixpkgs/pull/477756:
```
      > /build/source/src/place_detailed/tetris_legalizer.cpp: In member function 'std::pair<bool, int> coloquinte::TetrisLegalizer::attemptPlacement(int, int) const':
       > /build/source/src/place_detailed/tetris_legalizer.cpp:48:20: error: 'clamp' is not a member of 'std'
       >    48 |     int pos = std::clamp(x, b, e);
       >       |                    ^~~~~
```
lemon-graph is needed for openroad, which is needed for Librelane which I am trying to package for Nix.
@NixOS/nixpkgs-committers This is one of seven PRs for Librelane.
