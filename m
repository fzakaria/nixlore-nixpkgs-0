From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tora: fix build with cmake4, mark as broken
Date: Mon, 27 Oct 2025 20:34:18 +0000
Message-ID: <455510.c3453200355@nixpkgs.nixlore.dev>
In-Reply-To: <455510@nixpkgs.nixlore.dev>
References: <455510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455510#issuecomment-3453200355
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can make it build (and run):

add this above:
```nix
let
  dtl = fetchFromGitHub {
    owner = "cubicdaiya";
    repo = "dtl";
    tag = "v1.21";
    hash = "sha256-s+syRiJhcxvmE0FBcbCi6DrL1hwu+0IJNMgg5Tldsv4=";
  };

in
```

and then in `postPatch': 
```sh
    rm -rf extlibs/dtl
    ln -s ${dtl} extlibs/dtl
```
