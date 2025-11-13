From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 14:01:00 +0000
Message-ID: <460730.c3527970890@nixpkgs.nixlore.dev>
In-Reply-To: <460730@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#issuecomment-3527970890
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I need to fix the tests on darwin with something like : 
```nix
  checkFlags = lib.optionals.stdenv.isDarwin [
    # Disable tests that require a running server on darwin
    "-run=^(Test(?!StartServer))"
  ];
```

Or is this normal ?
