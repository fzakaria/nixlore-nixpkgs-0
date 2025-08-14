From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "tiled: 1.11.2 -> 1.11.90", disable auto update
Date: Thu, 14 Aug 2025 08:29:15 +0000
Message-ID: <433572.c3187472498@nixpkgs.nixlore.dev>
In-Reply-To: <433572@nixpkgs.nixlore.dev>
References: <433572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433572#issuecomment-3187472498
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally the package maintainer catches the version and acts accordingly

This won't really work, because auto bumps are often merged by non-maintainers after a while.

You could add an assert to guard against this specific version, so that eval will fail. But that would effectively just disable auto-updates until v1.12 is released.  You could also directly disable auto updates via a `# nixpkgs-update: no auto update` comment somewhere.

Or, you can write a custom update script to guard against this odd upstream behavior. Maybe using `nix-update-script` with a custom version regex is already enough - it should work for quite a while to use a regex to match only single-digit-patch versions.

> Maybe the bot can compare the date when the version tag was released as a safety feature?

That won't work for any package that releases multiple major/minor versions and could also lead to downgrades.
