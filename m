From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 02:13:27 +0000
Message-ID: <558216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **installAgentSkills: init hook**
- **installAgentSkills: add tests for hook**
- **doc/installAgentSkills: init hook docs in manual**
- **hunk: use installAgentSkills**
- **gh-stack: use installAgentSkills**
- **herdr: use installAgentSkills**
- **nu_scripts: use installAgentSkills**
- **worktrunk: use installAgentSkills**

I don't use LLMs/agentic tools in my personal life, but I think this would be useful
for $JOB. Also:

We're quickly seeing a bunch of competing standards to handle vendoring
programs' LLM/agent skills into Nixpkgs. We should standardize early and handle
this sanely before it becomes a mess.

Because I'm not very familiar with this ecosystem, I referenced:
- https://agentskills.io/home
- https://github.com/agentskills/agentskills

Hopefully this hook can also set the standard for downstream consumers like
llm-agents.nix.

For more context, see: https://github.com/NixOS/nixpkgs/issues/547426

Resolves: https://github.com/NixOS/nixpkgs/issues/547426

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558216
base-commit: 2b921c4a8074949ff0669ab5e85a6c1c77eda170
