From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Tue, 21 Oct 2025 09:11:09 +0000
Message-ID: <453948.c3425551480@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#issuecomment-3425551480
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to see the changes in “by-name/various: move default values to override interface”, “by-name/various: use scopes as arguments”, “aegisub: remove overrides from all-package.nix”, and “by-name/various: move overrides to package.nix” consistently move the overrides into a `let … in …` in `package.nix` rather than adjusting all the references in the files.
> 
> This will not always produce what I think is a superior end result, but in some cases it will, and it minimizes churn – both review and `git blame` – while making it easier to review for correctness. Since the packages were written this way to begin with, we should by default assume that the identifiers they chose are appropriate – and if we think we should remove that layer of indirection, that should be a separate refactoring change, distinct from this mechanical lifting.

Unfortunately, the addition of that let block is not easily automated with the ast-grep based scripts, I have.

I now addressed this feedback - in a compromise that is fair, I think. The majority of packages still uses the simple replacement, because they are really simple cases.

Everything that I felt was either more complex or where intent to do things differently in the expression was visible, uses the `let` pattern now.

There is one review comment open, but I just left that for visibility. I don't intend to do something about it in here.

From my perspective, this is ready.
