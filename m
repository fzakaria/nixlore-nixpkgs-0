From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/litellm: warn when stateDir is outside /var/lib
Date: Thu, 05 Mar 2026 23:53:12 +0000
Message-ID: <497027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497027
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
The `services.litellm` module provisions state via systemd `StateDirectory`, which places state under `/var/lib`, while the module also exposes `services.litellm.stateDir`.

To reduce confusion and avoid common misconfigurations with `DynamicUser = true`, this adds:
- clarification to the `stateDir` option documentation
- a warning when `stateDir` is set outside `/var/lib`

## Notes / follow-ups
Supporting arbitrary state paths would likely require a larger change (e.g. an option to disable `DynamicUser` and run as a persistent user, plus directory provisioning/ownership management).

## Test plan
- [ ] Evaluate a config with `services.litellm.stateDir = /home/foo;` and confirm a warning is emitted

🤖 Generated with [eca](https://eca.dev)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497027
base-commit: 45664cea962751d70e1cbb1f01724da3872802d1
