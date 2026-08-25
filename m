From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-unrar: fix build error
Date: Tue, 25 Aug 2026 22:58:30 +0000
Message-ID: <556246.c5418026918@nixpkgs.nixlore.dev>
In-Reply-To: <556246@nixpkgs.nixlore.dev>
References: <556246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556246#issuecomment-5418026918
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing i would say is that the package should be moved into `pkgs/development/python-modules/unrar` with a proper alias set

so like this?

pkgs/top-level/python-aliases.nix:
```
python-unrar = unrar; # Added 2026-08-25
```

and 
pkgs/top-level/python-packages.nix:
`python-unrar = callPackage ../development/python-modules/python-unrar { inherit (pkgs) unrar; };` -> `unrar = callPackage ../development/python-modules/unrar { inherit (pkgs) unrar; };`
