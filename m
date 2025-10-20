From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 19:21:02 +0000
Message-ID: <453948.r3357562686@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#pullrequestreview-3357562686
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see the changes in “by-name/various: move default values to override interface”, “by-name/various: use scopes as arguments”, “aegisub: remove overrides from all-package.nix”, and “by-name/various: move overrides to package.nix” consistently move the overrides into a `let … in …` in `package.nix` rather than adjusting all the references in the files.

This will not always produce what I think is a superior end result, but in some cases it will, and it minimizes churn – both review and `git blame` – while making it easier to review for correctness. Since the packages were written this way to begin with, we should by default assume that the identifiers they chose are appropriate – and if we think we should remove that layer of indirection, that should be a separate refactoring change, distinct from this mechanical lifting.
