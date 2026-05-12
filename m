From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Tue, 12 May 2026 21:23:43 +0000
Message-ID: <481370.rc3229938922@nixpkgs.nixlore.dev>
In-Reply-To: <481370.patch.d1512b7942f8@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev> <481370.patch.d1512b7942f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370#discussion_r3229938922
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix

Quick fix for anyone wanting it:
```suggestion
  patches = [
    # Fix test imports: add the source tree's beetsplug/ to beetsplug.__path__
    # so relative imports resolve when loading filetote via importlib.
    ./fix-test-imports.patch

    (prev.fetchurl {
      url = "https://patch-diff.githubusercontent.com/raw/gtronset/beets-filetote/pull/287.patch";
      hash = "sha256-BXF00M4hsBeGPBCAdp4x7Cv4DEywxSrkzTLVJDYTabU=";
    })
  ];
```
