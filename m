From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 17:30:22 +0000
Message-ID: <497465.c4164248515@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4164248515
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the latest review feedback in the existing single commit.

Changes:
- move the fixed-output `node_modules` derivation into a local `let` binding instead of a top-level derivation attr
- replace the shell `$@` accumulator in `bun install` with an explicit array
- stop using `NIX_BUILD_TOP` for the return `cd` and use a saved working directory instead

Validation:
- `nix build -L .#t3code`
- install-time `versionCheckHook` still passes

I force-pushed the amended single-commit branch just now.
