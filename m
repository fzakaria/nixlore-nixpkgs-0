From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fish: 4.7.1 -> 4.8.0
Date: Wed, 24 Jun 2026 11:45:04 +0000
Message-ID: <534907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534907
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #534896.

fish 4.8.0 stopped installing `share/fish/tools/` and embeds those scripts in the binary instead, which broke the NixOS module's completion generator and the `fishConfig` passthru test.
Fixed both by extracting via `status get-file`.

See #534903 for reducing the rebuild count, we should merge that first and then rerun CI here.

Changelog: https://github.com/fish-shell/fish-shell/releases/tag/4.8.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534907
base-commit: b28538e3ec0b3776e8c0deeaeb84332f430df5e0
