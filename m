From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vikunja, vikunja-desktop: 0.24.6 -> 1.0.0
Date: Sun, 01 Feb 2026 17:18:43 +0000
Message-ID: <485860.r3736255774@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860#pullrequestreview-3736255774
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've had another look at the Vikunja release notes; given this is a major upgrade with breaking changes, I think an entry in the release notes and some module changes would be appropriate:

- CORS is now enabled by default: either `service.publicurl` must now be set or CORS must be explicitly disabled. Otherwise, **Vikunja will not start anymore**. The module currently does neither.
- changes in API routes: breaking change
- SQLite path handling has changed: this doesn't affect the defaults set in the NixOS module (absolute path) but may have impact for users who changed the path.
- changes in settings structure: braking changes, existing setups will need adjustment
- setting names can now be suffixed with `_FILE` [to be read from a file](https://vikunja.io/docs/config-options/#reading-config-values-from-files). This massively improves secret handling. At least the documentation in the module could/should be updated here.
