From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sat, 09 Aug 2025 21:48:37 +0000
Message-ID: <428076.c3172117117@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3172117117
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--option eval-system`, thus we'd have to run this eval on 4 different GitHub actions runners instead of `ubuntu-24.04-arm`. This is not going to work well, especially for darwin.

Why are we setting `eval-system`? Nixpkgs can be called purely and I'd say any place that uses `builtins.currentSystem` instead of the appropriate  `localSystem`/`crossSystem`/`*Platform` is arguably a bug.
