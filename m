From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/firefox: add font rendering regression test
Date: Sun, 02 Aug 2026 00:53:15 +0000
Message-ID: <548283.r4836290585@nixpkgs.nixlore.dev>
In-Reply-To: <548283@nixpkgs.nixlore.dev>
References: <548283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548283#pullrequestreview-4836290585
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new NixOS VM test to catch Firefox UI/font rendering regressions (using OCR on screenshots) similar to the fontconfig-related regression reported in #540847, and wires it into the NixOS test suite so it runs in CI.

**Changes:**
- Introduce a new OCR-based Firefox font rendering regression test that loads a local HTML page and verifies visible text in the page body, URL bar, and tab title.
- Register the new test in `nixos/tests/all-tests.nix` so it’s executed by the NixOS test harness.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| nixos/tests/firefox/font-rendering.nix | New OCR-based GUI test for Firefox rendering (page body, URL bar text, tab title) under Cage/Wayland. |
| nixos/tests/all-tests.nix | Adds the new `firefox-font-rendering` test to the global test list. |

Suppressed comments (1)
**nixos/tests/firefox/font-rendering.nix:77**
* These `wait_for_text` calls interpolate Nix strings into the Python test script without quoting, which makes the Python invalid and also unintentionally treats the content as a regex. Serialize the values as Python string literals (e.g. `builtins.toJSON`) and escape regex metacharacters if you want a literal match.
```
      with subtest("2. Firefox renders text in url bar"):
        machine.wait_for_text(${escapeNixString pageFileName}, timeout=20)

      with subtest("3. Firefox renders the page title in tab bar"):
        machine.wait_for_text(${escapeNixString pageTitle}, timeout=20)
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
