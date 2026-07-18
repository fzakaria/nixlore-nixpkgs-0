From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skops: Disable tests throwing a deprecation warning
Date: Sat, 18 Jul 2026 20:56:36 +0000
Message-ID: <542005.c5012894406@nixpkgs.nixlore.dev>
In-Reply-To: <542005@nixpkgs.nixlore.dev>
References: <542005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542005#issuecomment-5012894406
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while waiting for the nixpkgs-review i found a simpler solution that will break once matplotlib is bumped:

```nix
  # Override the overly strict pyproject.toml:tool.pytest.ini_options.filterwarnings
  pytestFlags = [
    "-W"
    "ignore::FutureWarning"
    "-W"
    "ignore::DeprecationWarning"
  ];
```
