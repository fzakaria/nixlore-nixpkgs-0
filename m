From: "brettinternet" <brettinternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hum: init at 0.9.1
Date: Fri, 11 Sep 2026 19:59:32 +0000
Message-ID: <562380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562380
X-GitHub-Login: brettinternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Hum 0.9.1 to nixpkgs using `buildGo127Module`.

- Uses the tagged `brettinternet/hum` v0.9.1 source
- Sets `CGO_ENABLED=0`
- Embeds version `0.9.1` and a reproducible build time via ldflags
- Verifies `hum --version` with `versionCheckHook`
- Adds Brett (`brettinternet`) to the maintainer list

Validation:
- `nix build -L .#hum` passed on x86_64-linux and aarch64-darwin
- `./result/bin/hum --version` printed the expected version and reproducible timestamp
- `nix run github:Mic92/nixpkgs-review -- wip` passed with one package built: `hum`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562380
base-commit: 8d7d1d63da2854f44d8d4ae6e3c064150b6c2271
