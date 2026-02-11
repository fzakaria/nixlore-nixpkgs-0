From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: init typos check
Date: Wed, 11 Feb 2026 01:17:15 +0000
Message-ID: <455924.r3782423331@nixpkgs.nixlore.dev>
In-Reply-To: <455924@nixpkgs.nixlore.dev>
References: <455924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455924#pullrequestreview-3782423331
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I feel like the downsides outweigh the benefits here. A large section of files are blocklisted by default, and another large section of files will need constant `# typos: ignore-next-line` comments that do nothing but clutter code. Having a separate config file hidden away in `ci/` is also horrible UX for new contributors who happen to add a new file that has an unrecognised but correctly spelled noun in it.

Finally, I don't know if there's a tangible benefit for any of this. Most people using NixOS won't be reading the corrected code comments anyways. The only benefit I see from a typos linter is if it's restricted to option descriptions in `nixos/modules`, `meta.{longD,d}escription` attributes for packages and `.md` files in `{,nixos/}doc`, as that's where most people would see typos anyway.
