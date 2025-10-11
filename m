From: "kik4444" <kik4444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Sat, 11 Oct 2025 08:40:48 +0000
Message-ID: <440634.c3393070222@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3393070222
X-GitHub-Login: kik4444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. So for what it's worth, your issue is not _that_ narrow :(

I started booting back into older and older generations to find one where I could print some documents (thankfully I use git for everything NixOS-related). The last commit to [canon-cups-ufr2](https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/by-name/ca/canon-cups-ufr2) is on 2025-04-10.

I jumped into one generation `plasma-25.05.20250402.2c8d3f4` which is supposed to be before the last commit, but it didn't work either. It didn't show the same error message as OP though. It just didn't show anything and my print queue didn't receive anything.

I jumped again to an even older generation `plasma-25.05.20250301.303bd80` and there it finally worked. In this generation this was my flake.lock
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1740828860,
        "narHash": "sha256-cjbHI+zUzK5CPsQZqMhE3npTyYFt9tJ3+ohcfaOF/WM=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "303bd8071377433a2d8f76e684ec773d70c5b642",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-master": {
      "locked": {
        "lastModified": 1741003771,
        "narHash": "sha256-OkNajhsCvgdL5RcELv/Vq73BlDu3r2bi9jiKcbDBIyA=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "99a974455aa2dd69fcd1ff048ca7ed3fc02d9855",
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
        "nixpkgs": "nixpkgs",
        "nixpkgs-master": "nixpkgs-master"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
