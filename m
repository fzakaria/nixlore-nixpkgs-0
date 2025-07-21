From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] POC: automated linting of nixpkgs with rules files
Date: Mon, 21 Jul 2025 10:23:32 +0000
Message-ID: <427098.c3096072503@nixpkgs.nixlore.dev>
In-Reply-To: <427098@nixpkgs.nixlore.dev>
References: <427098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427098#issuecomment-3096072503
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some experiments with ast-grep as well, while refactoring `substituteAll` to `replaceVars`, see https://github.com/technowledgy/refactor-tractor. The rules I used there are also auto-fixing.

You already mentioned that ast-grep can parse other code, too. Most importantly, it's possible to set up language injections, for example for bash code. There is a very limited example for some special cases here: https://github.com/technowledgy/refactor-tractor/commit/200fc187f04ded6a130c9b48cab6eed2eed9f9df. This means, it would be possible to lint the bash code *inside* nix expressions, too.

> There is prior art such as nixpkgs-vet, nixpkgs-hammer, etc... The difference here is that the rules would live in rule files, sitting in nixpkgs. By having them here, it makes it easy to understand, discuss and evolve them alongside the code.

Having linting rules live in files inside the nixpkgs repo is certainly a big plus, I think. On the flip side, I think this would probably not be able to replace any of the existing tools: Certainly not treefmt / nixfmt. But also not `nixpkgs-vet`, because this implements some rules that are impossible to express in ast-grep: Stuff like where the files are created, where relative paths point (not outside the by-name folder) etc.

Personally, I think ast-grep's biggest value is in the ability to do ad-hoc stuff. To experiment. To codify treewides. To do migrations from one pattern to another.

That being said, I could still imagine something where we add another ast-grep job to CI. This would allow people to experiment and codify certain rules. Imho, the goal should then be to move those rules to `nixpkgs-vet` once they have been stabilized.

Although I already see one example in this PR of a rule, that I would not like to have in nixpkgs-vet / any *other* repo: Everything that refers to specific attributes in nixpkgs and keeps a list of those, should stay in-tree forever. Otherwise, we're moving into what `cabal2nix` currently does, and that's really annoying to deal with. Ofc, we could also do that with config files for nixpkgs-vet.
