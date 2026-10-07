From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nchat: 5.16.9 -> 5.19.18
Date: Wed, 07 Oct 2026 09:33:10 +0000
Message-ID: <571235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571235
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: [5.17.26](https://github.com/d99kris/nchat/releases/tag/v5.17.26), [5.18.20](https://github.com/d99kris/nchat/releases/tag/v5.18.20), [5.19.18](https://github.com/d99kris/nchat/releases/tag/v5.19.18)

Version, source hash and `libcgowm` vendor hash were bumped with `nix-update`.

`go-libs-build.patch` no longer applied: upstream now picks the Go library through a `WMCHAT_GOLIB` variable in `lib/wmchat/CMakeLists.txt` (to support a combined WhatsApp+Signal archive), so that hunk is rebased. The intent is unchanged: link the prebuilt `libcgowm` instead of building it from CMake. `fix-darwin.patch` still applies as is.

One difference in the output: `libexec/nchat/compose` is gone, since upstream bundles its helper scripts inside the executable from 5.17 on. `share/doc/nchat/{LICENSE,THIRD_PARTY_LICENSES}` are new.

Tested on x86_64-linux with my own accounts, reusing the existing 5.16.9 profile directories: WhatsApp and Telegram both connect, load chats, and send and receive messages.

I used Claude Code (claude-opus-5-5) to rebase the patch and to write this description; I reviewed the diff and did the testing above myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571235
base-commit: 444689529d1fa800a249fd95d6bbf2ea172b55f8
