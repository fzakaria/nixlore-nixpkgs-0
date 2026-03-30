From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 09:22:06 +0000
Message-ID: <497465.c4153526383@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4153526383
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the latest review round in the existing single commit.

Changes:
- inherit `strictDeps` into the fixed-output `node_modules` derivation
- remove the extra `./` prefixes from the `bun install` filter list
- replace the explicit missing-version `echo` with a silent assertion
- loop the app builds instead of spelling out three separate `bun run --cwd ... build` lines

Rebuilt with `nix build -L .#t3code`; the package and install-time version check still pass.
