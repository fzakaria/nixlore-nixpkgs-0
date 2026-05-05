From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-merge-bot: grammar maintainers can't merge tree-sitter grammar updates
Date: Tue, 05 May 2026 07:56:42 +0000
Message-ID: <516770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516770
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge-bot refuses to let grammar maintainers (I'm one of them) merge `tree-sitter` grammar updates via @NixOS/nixpkgs-merge-bot merge, even though they are listed as maintainers of the specific grammar.

Consider #516444, I'm the  maintainer of `tree-sitter-grammars.tree-sitter-swift` but the bot says only @amaanq and @uncenter (maintainers of tree-sitter) are eligible.

The bot determines which package a PR touches by extracting the `by-name` directory name from the file path with `filename.split('/')[3]` in [ci/github-script/merge.js](ci/github-script/merge.js).
For `pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix`, this gives `"tree-sitter"`, then looks up `maintainers["tree-sitter"]` which results in `[uncenter, amaanq]`, missing `aciceri`.

This is correct per [RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md) because one by-name directory should be linked to one package which should be linked to one set of maintainers. The issue is that `tree-sitter`'s `by-name` directory also contains the sources for `tree-sitter-grammars.*`, which are separate packages with their own maintainers. This breaks the RFC 140 assumption.

This has been recently changed in #513355 and was motivated by enabling the merge-bot for grammar updates.

The problem of where to put package sets after the introduction of `by-name` has been tackled by  [RFC 197](https://github.com/quantenzitrone/rfcs/blob/packagesets/rfcs/0197-package-set-definitions.md) but it's still in draft.

---

At this point I think we have the following options:
1. wait for RFC 197 to be accepted and implemented
2. refactor the bot code to make it check against the real evaluated maintainers instead of looking up at that hardcoded path, honestly I don't really like because it would break the RFC 140's implicit assumption for which there is only one package for each directory under `by-name`
3. split `garmmar-sources.nix` and create single directories under `by-name`, I don't like this, there should be a proper way for managing package sets
4. temporarily aggregate all the maintainers of the various grammars and make them maintainers of the `tree-sitter` package so everyone can merge both `tree-sitter` and the grammars, still not a real solution

Honestly, after all, I think that reverting #513355 and waiting for RFC 197 would be the cleanest thing to do. 

cc @uncenter @amaanq @teto @kimburgess @quantenzitrone @Hythera

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516770
