From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation missing on when to add a warning to aliases
Date: Wed, 25 Feb 2026 00:15:36 +0000
Message-ID: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewers have been giving conflicting reviews on package renaming PRs.

@gepbird @Hythera @magnetophon @wolfgangwalther @teto & @qweered have been telling to add `warnAlias` straight away:

- https://github.com/NixOS/nixpkgs/pull/479415#discussion_r2683811835
- https://github.com/NixOS/nixpkgs/pull/479415#discussion_r2688385586
- https://github.com/NixOS/nixpkgs/pull/488477#discussion_r2785234003
- https://github.com/NixOS/nixpkgs/pull/488478#discussion_r2788541246
- https://github.com/NixOS/nixpkgs/pull/488485#discussion_r2781194064
- https://github.com/NixOS/nixpkgs/pull/489651#pullrequestreview-3789120355
- https://github.com/NixOS/nixpkgs/pull/462405#issuecomment-3542131247
- https://github.com/NixOS/nixpkgs/pull/468955#discussion_r2598779581)

@bjornfor has been telling, `warnAlias` should be added after one release cycle or after renames have been backported to stable:
- https://github.com/NixOS/nixpkgs/pull/489719#pullrequestreview-3836991946
- https://github.com/NixOS/nixpkgs/pull/489656#discussion_r2796936189
- https://github.com/NixOS/nixpkgs/pull/488485#discussion_r2797817047

## Arguments for adding `warnAlias` directly:
- faster deprecation
  - **Counter**: deprecation is too quick
- Context of alias gets lost when aliases are converted to `warnAlias`
  manual rename message could be (e.g. #489656)
  > "'foo' has been renamed to 'bar'"

  or (example from #480126)
  > "'foo' has been removed due to reason, use 'bar' instead."

  automatic rename message would always be
  > "'foo has been renamed to/replaced by 'bar'"

  -> the manual message is more clear
  - **Counter**: automatic message is clear enough
    second example pr doesn't create an unactionable warning so it doesn't count

## Arguments for not adding `warnAlias` straight away:
- When unstable has a `warnAlias` and stable does not have the new package name, one cannot have a configuration or nixos module that works for both stable and unstable without having countless warnings on unstable.
  -> warnings are not actionable without breaking stable
  - **Counter**: you can just ignore the warnings
- @bjornfor remembers that in the beginning (when they started using NixOS) there were aliases, and eventually they became warnings/errors (after at least one release period). There even exists `maintainers/scripts/remove-old-aliases.py`, which is built upon the "alias -> warning -> error" flow. As far as they can tell, aliases were never meant to be direct warnings. Going straight to warning for aliases feels to them like some recent development, presumably by people running nixpkgs-unstable exclusively?

## Additional Context

- The `maintainers/scripts/remove-old-aliases.py` script has relatively recently been adapted to the "alias -> warning -> error" flow https://github.com/NixOS/nixpkgs/pull/427017

## What now

I don't care a lot about whether aliases should be `warnAliases` or not, but getting conflicting reviews on PRs is shitty and creates a deadlock situation.
So either we come to some solution here together or we have to ask the nixpkgs core team or the SC.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493853
