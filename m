From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.yamlcore: 0.0.4 -> 0.1.1
Date: Mon, 16 Nov 2026 16:36:10 +0000
Message-ID: <589088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589088
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `yamlcore` to 0.1.1 and relaxes `librelane`'s pin on it, replacing #587641.

- `python3Packages.yamlcore: 0.0.4 -> 0.1.1`: r-ryantm's commit from #587641, unchanged. Changelog: https://github.com/perlpunk/pyyaml-core/blob/v0.1.1/Changelog.md
- `librelane: relax yamlcore dependency`: librelane 3.0.17 pins `yamlcore<0.1.0`, so it failed its runtime dependency check (see the review in #587641). 0.1.1 only makes libyaml optional: the `C*` loader/dumper classes are now defined only when PyYAML has libyaml. Ours does, and `CCoreLoader`, which librelane uses, is unchanged.

Tested on x86_64-linux: `librelane` builds; loading YAML with `yamlcore.CCoreLoader` gives YAML 1.2 core results (`yes` stays a string, `0o17` is 15).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589088
base-commit: 09f5fab8affec328c555d933aa0a66d8d4cb1ba4
