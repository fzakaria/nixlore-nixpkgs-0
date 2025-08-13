From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "treewide: drop usage of nixfmt-rfc-style alias"
Date: Wed, 13 Aug 2025 20:44:00 +0000
Message-ID: <433437.c3185718892@nixpkgs.nixlore.dev>
In-Reply-To: <433437@nixpkgs.nixlore.dev>
References: <433437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433437#issuecomment-3185718892
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if these update scripts added back `nixfmt` and/or `nixfmt-rfc-style` to the shebang, because their respective package maintainers weren't aware they were supposed to run their update scripts from within the nixpkgs shell?

I looked into that:
- One of them did in #401729.
- Another update script was added since then: #401636.
- The `xorg` one is special, because it runs `nix-shell --pure`. So relying on the environment won't work there. Maybe that's why it was left out of the original commit.
