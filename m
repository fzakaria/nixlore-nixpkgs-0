From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stdenv: linux: simplify bootstrap by inheriting per-stage packages
Date: Fri, 22 May 2026 02:50:22 +0000
Message-ID: <519965.c4514563468@nixpkgs.nixlore.dev>
In-Reply-To: <519965@nixpkgs.nixlore.dev>
References: <519965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519965#issuecomment-4514563468
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Estimated from my nix-output-monitor logs:

nuke-refs       3 × ~3s   ≈  9s 
autoconf-2.69   1 × 8s    =  8s
python3-minimal 1 × 163s  = 163s
libxcrypt       1 × 42s   = 42s

direct subtotal           ≈ 222s  (~3m 42s of aggregate CPU)
4 transitive            +  ~30–90s (unknown which 4; small if they're m4/expat-class)

total CPU time saved      ≈ 4–5 min
