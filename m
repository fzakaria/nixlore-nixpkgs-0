From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pwvucontrol
Date: Wed, 04 Nov 2026 07:27:02 +0000
Message-ID: <583018.c6625205658@nixpkgs.nixlore.dev>
In-Reply-To: <583018@nixpkgs.nixlore.dev>
References: <583018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583018#issuecomment-6625205658
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this command on my nixos configuration flake, that I slightly modified to build `pwvucontrol` in isolation (I wanted to do it on the exact nixpkgs revision I tried updating to). I can reproduce the error on this simple flake:

```
# flake.nix
{
  description = "Minimal flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/master";
  };

  outputs = { self, nixpkgs, ... }: {
    packages.x86_64-linux.pwvucontrol = (import nixpkgs { system = "x86_64-linux"; }).pwvucontrol;
  };
}
```

```
# flake.lock
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1793651605,
        "narHash": "sha256-6THYw6SNeWsUaXIM2GtsnOCtr7glUVgEb7ZjbXfl1Fc=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "7a81d5e3ba5b49c4cc68eb0b177695b2f057c22a",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "master",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

Yes, I do track "master" on my main NixOS machine.
