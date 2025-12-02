From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prefer-remote-fetch does not expose attributes for fetchers
Date: Tue, 02 Dec 2025 16:53:53 +0000
Message-ID: <467200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467200
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some fetchers, like `fetchgit` expose additional attributes (`fetchgit.getRevWithTag`). When the `prefer-remote-fetch` overlay is applied, these attributes are no longer exposed.

The only usage I know of is `fetchFromGitHub` when `fetchgit` is used internally.

## Steps to reproduce
```shell
nix-build -E '(import <nixpkgs> { overlays = [(self: super: super.prefer-remote-fetch self super)]; }).fetchFromGitHub { owner = "NixOS"; repo = "nixpkgs"; rev = "b4f59db7583ec331051831a679eda8f3b5c62c24"; forceFetchGit = true; }'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467200
