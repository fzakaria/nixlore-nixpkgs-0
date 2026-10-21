From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: which English spelling should the manuals use?
Date: Wed, 21 Oct 2026 23:22:03 +0000
Message-ID: <577106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577106
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Nixpkgs does not say which English spelling to use in its documentation, and the manuals currently mix several.  Authors and reviewers have no rule to follow.

I could not find a rule in `CONTRIBUTING.md`, `doc/README.md`, `doc/styleguide.md` (added in #523597) or the NixOS manual's contributing chapter.  The Nix manual does have one: ["Use British English"](https://github.com/NixOS/nix/blob/master/doc/manual/source/development/documentation.md), described as "a somewhat arbitrary choice to force consistency" (NixOS/nix#9017).  It does not say whether to write `-ise` or `-ize`, and the manual's own text is mixed (last row of the table below).

Three spelling standards are in play:

- American spelling: `color`, `center`, `defense`, `catalog`, `organize`, `analyze`.
- [Oxford spelling](https://en.wikipedia.org/wiki/Oxford_spelling), British spelling with `-ize` and `-yse` as used by Oxford University Press and many international bodies: `colour`, `centre`, `defence`, `catalogue`, `organize`, `analyse`.
- British spelling with `-ise`, as in `nix-store --realise` and `nix store optimise`: `colour`, `centre`, `defence`, `catalogue`, `organise`, `analyse`.

Rough whole-word counts for Nixpkgs at dd7f9cacc519 and the Nix manual at NixOS/nix@42d96171bbef.  The first two columns count ten word pairs (behaviour/behavior, favour/favor, artefact/artifact, catalogue/catalog, defence/defense, labelled/labeled, modelling/modeling, cancelled/canceled, analyse/analyze, neighbour/neighbor), where British and Oxford spelling agree against American.  The last two columns count `-ise` against `-ize` forms of about 50 verb stems (initialise, optimise, customise and so on), where Oxford spelling sides with American.

| Where | British and Oxford (`behaviour`) | American (`behavior`) | `-ise` | `-ize` |
| --- | ---: | ---: | ---: | ---: |
| `doc/**/*.md` (excluding release notes) | 18 | 71 | 33 | 111 |
| `nixos/doc/manual/**/*.md` (excluding release notes) | 1 | 8 | 12 | 15 |
| `nixos/modules/**/*.nix` | 39 | 153 | 107 | 466 |
| Release notes (`doc/release-notes`, `nixos/doc/manual/release-notes`) | 65 | 124 | 16 | 75 |
| Nix manual (`doc/manual/source/**/*.md`, excluding release notes) | 4 | 29 | 142 | 76 |

Some hits are identifiers or protocol terms, and `virtualisation` (an option path) is excluded.  Making the existing text in the first two rows conform would change about 64 spellings for American, 124 for Oxford and 205 for British with `-ise`.

Earlier discussion was about identifiers and command names, not prose.  #10723 (`virtualisation.*` vs `virtualization.*`) was opened in 2015 and closed as stale in 2025.  NixOS/nix#1902 (`optimise` vs `optimize`) was resolved in 2026 by adding an alias in NixOS/nix#15997.  I found no issue or PR that proposes a spelling for the manuals' prose.

This issue is only about prose.  Option names, attribute names and commands keep their current spelling.

I have no preference and would like the community to decide.  Which spelling should the manuals use: American, Oxford, British with `-ise`, or none of these (for example, any spelling as long as each page is consistent)?  And should existing text be converted, or only text that is edited for other reasons?

Disclosure under the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): the analysis above was done by an LLM and may contain mistakes, so please point out anything that looks wrong.

### Proposed solution

```markdown
Once there is a decision, add a short section to `doc/styleguide.md`, for example after "Capitalization".
The first sentence depends on the outcome:

- American: Use American spelling in prose, for example `color`, `center`, and `organize`.
- Oxford: Use Oxford spelling in prose: British spelling with `-ize`, for example `colour`, `centre`, and `organize`.
- British with `-ise`: Use British spelling in prose, for example `colour`, `centre`, and `organise`.
- Any: Use any English spelling, and keep it consistent within a page.

### Spelling

[First sentence of the chosen outcome.]
Write identifiers, command names, and quoted text exactly as they appear.
For example, the option path is `virtualisation.docker.enable`.
```

### Notify maintainers

@NixOS/documentation-team

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577106
