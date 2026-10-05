From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: Wrap `passmenu` when installing extensions
Date: Mon, 05 Oct 2026 02:30:26 +0000
Message-ID: <570275.r5409487840@nixpkgs.nixlore.dev>
In-Reply-To: <570275@nixpkgs.nixlore.dev>
References: <570275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570275#pullrequestreview-5409487840
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The fix direction is right, but this breaks `pass-nodmenu.withExtensions`: with `dmenuSupport = false` there is no `bin/passmenu` and the build dies with `Cannot wrap '.../pass-env/bin/passmenu' because it does not exist` (repro: `nix build nixpkgs#pass-nodmenu.withExtensions (ext: [])`, succeeds on master). Suggesting a guard below.
