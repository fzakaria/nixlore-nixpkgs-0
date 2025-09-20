From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvchecker: 2.18 -> 2.19; modernize
Date: Sat, 20 Sep 2025 13:30:27 +0000
Message-ID: <444446.c3314972637@nixpkgs.nixlore.dev>
In-Reply-To: <444446@nixpkgs.nixlore.dev>
References: <444446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444446#issuecomment-3314972637
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `nvfetcher` works for me...

```
> gh co 444446
...
> nix-build -A nvfetcher
...
> cat nvfetcher.toml
[rustdeck]
src.github = "rustdesk/rustdesk"
fetch.github = "rustdesk/rustdesk"
# Compute outputHashes for git dependencies in cargo lock
cargo_lock = ["Cargo.lock"]
> ./result/bin/nvfetcher
# CheckGitHubRelease
    owner: rustdesk
    repo: rustdesk
# FetchGitHub
  owner: rustdesk
  repo: rustdesk
  rev: 1.4.2
  deepClone: False
  fetchSubmodules: False
  leaveDotGit: False
  sparseCheckout: []
Changes:
rustdeck: ∅ → 1.4.2
```
