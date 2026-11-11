From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] python3Packages.llm: 0.35 -> 0.37.1, plugin updates, and 15 new plugins
Date: Wed, 11 Nov 2026 00:14:07 +0000
Message-ID: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed `llm` was two releases behind, and several plugin updates were stuck behind it:
- `llm-mistral` new version 0.16
- `llm-tools-datasette` new version 0.1.1
- `llm-echo` new version 0.5

These all needed `llm>=0.36` and the nixpkgs-update bot wasn't bumping `llm` itself. In this PR I bring `llm` up to date, catch up the plugins, and package the actively maintained plugins from the [plugin directory](https://llm.datasette.io/en/stable/plugins/directory.html) and introduce simonw's own plugins that nixpkgs didn't have yet.

### Why the bot couldn't do this

I went through the nixpkgs-update logs to find out why `llm` fell so far behind. Master stayed on `llm` 0.31.1 from July until November 7. In the interim, upstream shipped 0.32 through 0.37.1. Two things blocked the bot, one after the other.

1. **August to early October:** the 0.31.1 package carried `do-not-commit-inside-content_hash-embeddings.patch`, a fix that upstream included in 0.32. Every automated bump failed because the patch no longer applied (`Hunk #1 FAILED` in `llm/embeddings_migrations.py`), so the bot never opened a PR. CC @rhendric on this one; IDK if we want to make the bot smart enough to do this.

2. **Mid-October to November 7:** the bump to 0.35, which drops that patch, went into staging as part of the openai 2 -> 3 update. While master had 0.31.1 and staging had 0.35, the bot refused to propose a conflicting master update (`Old version ... not present in staging derivation file`). 0.35 reached master with the staging-next 2026-10-29 merge.

The plugin updates failed during the same window because they needed a newer `llm` than master had. Now that the stale patch is gone, I expect the bot to keep `llm` current again.

### Updates

| Package | Change | Notes |
|---|---|---|
| `llm` | 0.35 -> 0.37.1 | |
| `llm-gemini` | 0.35 -> 0.36 | |
| `llm-echo` | 0.4 -> 0.5 | |
| `llm-mistral` | 0.15 -> 0.16 | Upstream moved to the `mistralai` SDK; I switched the tests to `httpx2-pytest` to match |
| `llm-ollama` | 0.16.2 -> 0.19.1 | |
| `llm-openrouter` | 0.6 -> 0.7.1 | |
| `llm-perplexity` | 2026.2.1 -> 2026.9.1 | I added `pytest-recording` so the cassette-backed tests replay instead of hitting the network, and dropped unused test inputs |
| `llm-tools-datasette` | 0.1 -> 0.1.1 | |
| `llm-venice` | 0.9.0 -> 0.9.1 | |

### New plugins

I wired all of these into `llm.withPlugins` and gave each a `passthru.tests` plugin-registration test.

| Package | Version | Upstream |
|---|---|---|
| `llm-all-models-async` | 0.1 | simonw |
| `llm-bedrock` | 0.4 | simonw |
| `llm-bedrock-anthropic` | 0.4.7 | sblakey (I used the PyPI sdist; upstream doesn't tag releases) |
| `llm-cmd-comp` | 1.2.0 | CGamesPlay |
| `llm-fragments-pdf` | 0.1.0 | daturkel |
| `llm-fragments-site-text` | 0.1.0 | daturkel |
| `llm-keys-ui` | 0.1 | simonw |
| `llm-mcp-client` | 0.1a0 | simonw |
| `llm-meta-ai` | 0.2 | simonw |
| `llm-openai-decisions` | 0.1 | simonw (I used the PyPI sdist; the 0.1 release has no tag) |
| `llm-public-ai` | 0.1 | simonw |
| `llm-tools-edit` | 0.1a0 | simonw |
| `llm-tools-exa` | 0.5.0 | daturkel |
| `llm-tools-rag` | 0.1.1 | daturkel |
| `llm-whisper-api` | 0.1.1 | simonw |

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586490
base-commit: 8e4ef59f4572d402af4dca759347d1c2e7a0e1e1
