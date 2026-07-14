From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] doc: fix malformed fenced divs
Date: Tue, 14 Jul 2026 21:04:23 +0000
Message-ID: <541946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541946
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fix four malformed fenced divs in the Nixpkgs manual sources:

- put the admonition class before explicit IDs in attrsets and customisation examples
- correct the trivial-build-helpers note fence length
- close the final fixed-point build-helper example

The malformed fences produce unbalanced HTML and visibly corrupt pages in renderers that support Pandoc-style fenced divs.

## Testing

- nix-build . -A nixpkgs-manual --no-out-link
- all 88 nixos-render-docs tests passed as part of the build
- rendered the affected pages with mmdoc and verified balanced div markup

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541946
base-commit: 029420eb8a9a31c5a0f663619caec1bcbda10296
