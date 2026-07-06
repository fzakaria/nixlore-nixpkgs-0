From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mas: 6.0.1 -> 7.0.0
Date: Mon, 06 Jul 2026 20:44:08 +0000
Message-ID: <530592.c4897446429@nixpkgs.nixlore.dev>
In-Reply-To: <530592@nixpkgs.nixlore.dev>
References: <530592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530592#issuecomment-4897446429
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chiming in here with my (novice) understanding after taking a look at the PR since I'm interested in seeing this land soon.

For `zsh`: nixpkgs’ `fixupPhase` runs `patchShebangs`, which rewrites executable script shebangs to interpreters found in the derivation inputs. dependency on nixpkgs `zsh` and patching the shebang seems like normal nixpkgs packaging behavior. but I saw at least one tangentially related example of using /bin/zsh for darwin-only nixpkgs.

MacVim: /bin/zsh is the Xcode project’s shellPath for a build phase. nixpkgs patches the script body but leaves shellPath = /bin/zsh intact, and the added script even uses zsh-specific syntax. See [macvim-xcode26.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/macvim-xcode26.patch).
mas: /bin/zsh is the shebang of an installed runtime wrapper, so patching it affects what users run after installation.

not a perfect precedent for an installed runtime wrapper, but might be evidence that replacing /bin/zsh isn't required.

For `jq`: I think the best option would be to use mas `/usr/bin/jq` preference and make fallback deterministic by resolving it to `${lib.getExe jq}` instead of `PATH` for older macos versions that may not have usr/bin/jq. Then the fallback could be dropped once mas implements the plan to make minimum supported version macos 15+
