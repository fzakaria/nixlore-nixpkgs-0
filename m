From: "maxalbert" <maxalbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: dyld[49449]: library not loaded
Date: Sun, 12 Oct 2025 22:31:32 +0000
Message-ID: <436881.c3395425433@nixpkgs.nixlore.dev>
In-Reply-To: <436881@nixpkgs.nixlore.dev>
References: <436881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436881#issuecomment-3395425433
X-GitHub-Login: maxalbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@motorlearner The lockfile shows that your flake is pinned to an old version of nixpkgs (from August 2024) which contains R version 4.4.1. This predates macOS 15 (released in September 2024) and lacks compatibility fixes for macOS 15.x.

Try running `nix flake update`. This should update to current nixpks with R 4.5.1, which includes fixes for macOS 15.x.

I get the same error as in your bug report when I use your original `flake.nix` and `flake.lock`, but after running `nix flake update` R starts without problems.

For the record, here is the updated `flake.lock` file:
```
{
  "nodes": {
    "flake-utils": {
      "inputs": {
        "systems": "systems"
      },
      "locked": {
        "lastModified": 1731533236,
        "narHash": "sha256-l0KFg5HjrsfsO/JpG+r7fRrqm12kzFHyUHqHCVpMMbI=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "11707dc2f618dd54ca8739b309ec4fc024de578b",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1760038930,
        "narHash": "sha256-Oncbh0UmHjSlxO7ErQDM3KM0A5/Znfofj2BSzlHLeVw=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "0b4defa2584313f3b781240b29d61f6f9f7e0df3",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1681028828,
        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
