From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gitlab.runner: improve and refactor certain aspects
Date: Sat, 16 May 2026 13:39:13 +0000
Message-ID: <520923.patch.bdc89aac4b19@nixpkgs.nixlore.dev>
In-Reply-To: <520923@nixpkgs.nixlore.dev>
References: <520923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520923/commits/bdc89aac4b19e95022d116b487bc062565412d97
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix `docker-network-mode` to not be `host`. This is not good by
    default.
    - Outsource job images into own file.
    - Add dedicated copy-from-image script to copy derivations from the
job
      images into the Nix store. Useful for cleaning the
`nix-daemon-store`.
    - Job images have a also a user `ci` (1000) useful for special jobs.
---
[nixlore: this commit changes 52466 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/bdc89aac4b19e95022d116b487bc062565412d97.patch
