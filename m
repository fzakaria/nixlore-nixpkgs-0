From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium: `vscodium.vscodeVersion` should be set to 1.112.0, not 1.112.01907
Date: Mon, 30 Mar 2026 20:30:14 +0000
Message-ID: <505096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505096
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vscodium uses a different version scheme from vscode upstream; for example, vscodium 1.112.01907 is based on vscode 1.112.0. The current version 1.112.01907 is especially inconvenient because the leading 0 prevents it from being parsed as a valid semantic version:

- nix-community/nix-vscode-extensions#182

But even when it’s valid, it’s wrong; e.g., 1.109.21026 (based on 1.109.2) should not compare as a greater version than 1.109.3.

Since `vscodium.vscodeVersion` exists for the purpose of extension compatibility, it should be set to 1.112.0 based on the [corresponding vscode version](https://github.com/VSCodium/vscodium/blob/1.112.01907/upstream/stable.json), not the vscodium version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505096
