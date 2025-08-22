From: "powelleric" <powelleric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] listmonk: 3.0.0 -> 5.1.0
Date: Fri, 22 Aug 2025 23:16:07 +0000
Message-ID: <428070.c3215928261@nixpkgs.nixlore.dev>
In-Reply-To: <428070@nixpkgs.nixlore.dev>
References: <428070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428070#issuecomment-3215928261
X-GitHub-Login: powelleric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked good for me using your update like this.  Thank you
```

  # Use the PR that updates listmonk to 5.0.3
  listmonkPkgs = import (pkgs.fetchFromGitHub {
    owner = "hrenard";
    repo = "nixpkgs";
    rev = "listmonk";  # branch name
    sha256 = "0x3lv8as7kqmv3h90hc9ikv1ysp99war6wlh33f434n0i25c8a1h";
  }) { system = pkgs.system; };
in
{
  # https://devenv.sh/basics/
  env.GREET = "devenv";

  # https://devenv.sh/packages/
  packages = [ pkgs.git listmonkPkgs.listmonk ];

```
