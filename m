From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: remove unneeded buildWithGit override for elisp packages
Date: Sun, 02 Aug 2026 05:49:20 +0000
Message-ID: <548095.c5155750679@nixpkgs.nixlore.dev>
In-Reply-To: <548095@nixpkgs.nixlore.dev>
References: <548095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548095#issuecomment-5155750679
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During compilation, some elisp packages need to access more things than what is available in the nix build sandbox.  Thus, their nix build fails.  For example, they need network access or need to run some commands.  See comments in melpa-packages.nix for more examples.

To properly fix this, we should patch those elisp packages and try to upstream the patch, which needs time and effort.  See comments in melpa-packages.nix for things to fix.  People are encouraged to fix them and remove override entries.  Some of my work on this can be seen in:

- https://github.com/NixOS/nixpkgs/pull/343925
- https://github.com/NixOS/nixpkgs/issues/335442

Alternatively, we can work around this issue to make nix build succeed by means like ignoring build errors (`ignoreCompilationError`) or making needed tools available (`buildWithGit`).

---

The removal of `buildWithGit` in this PR is, I think, due to fixes in magit and forge:

- https://github.com/magit/magit/issues/5490
- https://github.com/magit/forge/issues/828
