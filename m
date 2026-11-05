From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lib.modules: further performance cleanups
Date: Thu, 05 Nov 2026 19:11:43 +0000
Message-ID: <583396.c6666860975@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396#issuecomment-6666860975
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Commit 1
LGTM

### Commit 2
LGTM

### Commit 3
- This commit also makes me want `fixupOptionType` merged into `mergeOptionDecls` to unify the implementations. There's already a TODO comment for this. Ideally we would merge in `evalOptionValue` too, but we need that for `lib.types`, sadly.
- We can inline `declarations` into the attrset, and for the error message case, just read from `opt.declaration`.
- Same idea for `type` (`res` can just read from it). We could even use something like `${if getSubModules != null || !opt ? type then "type" else null}` in the merge. This would cost an extra attrset lookup for checking the warning, though.
- I think this has a behavior difference with `options = []`. In `fixupOptionValue`, it's not included if `opt.type.getSubModules or null == null`.

### Commit 4
- `addPrefix` should be inlined.
- We should do `let nested = ... in if nested.unmatchedDefns == [ ] then nested else {`, rather than constructing a new attrset every time.

### Commit 5
- We can inline `pushedDownDefinitions` as a function.
- It might be worth it to save on the `concatMap` with an `if rawDefinitionsByName ? ${name} then main-case else []`. depends on how often it triggers, and should be tested with `builtins.trace`.

Commit 6
- I'm untrustworthy of all this `?` when it comes to performance. It brings up `nrAvoided` by 2% on my config. I would personally keep the versions separated, and just use normal destructuring for each case, rather than trying to fit two different shapes into a square hole. Alternatively, we could see if our internal names could be changed, to prevent the `file / _file` and `value / config` separation.

### Commit 7
LGTM

### Commit 8
LGTM

### Commit 9
LGTM

### Commit 10
I would drop this one.
