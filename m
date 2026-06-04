From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 18:44:46 +0000
Message-ID: <527964.c4625119743@nixpkgs.nixlore.dev>
In-Reply-To: <527964@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#issuecomment-4625119743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why doesn't rns have lxmf in one of its `optional-dependencies`? This should be fixed upstream (and then added in Nixpkgs).

Here's how I would include the optional dependency in `pkgs/by-name/rn/rns/package.nix`:
```nix
{
  lib,
  python3Packages,
}:

python3Packages.toPythonApplication (
  python3Packages.rns.overridePythonAttrs (old: {
    dependencies = old.dependencies ++ lib.concatAttrValues old.optional-dependencies;
  })
)
```
(poetry does something similar)
And I disagree with @qbit about leaving this up to the user. Most top-level packages enable optional features.
