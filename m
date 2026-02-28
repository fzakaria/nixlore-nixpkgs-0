From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python314Packages.ploomber-core: disable outdated tests; ...ploomber-extension:drop
Date: Sat, 28 Feb 2026 09:50:59 +0000
Message-ID: <491152.c3976761911@nixpkgs.nixlore.dev>
In-Reply-To: <491152@nixpkgs.nixlore.dev>
References: <491152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491152#issuecomment-3976761911
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 8436996df9ebfa60998abaeff7b8b246cad62f23 `python3Packages.pyspark: modernize, add missing optional dependencies` broke the eval of optional depends as:

```
$ nix-instantiate -A pypy310Packages.pyspark.optional-dependencies
error:
       … while evaluating the attribute 'pipelines'
         at pkgs/development/python-modules/pyspark/default.nix:69:5:
           68|     ];
           69|     pipelines = finalAttrs.optional-dependencies.connect ++ finalAttrs.optional-dependencies.sql;
             |     ^
           70|     sql = [

       error: attribute 'optional-dependencies' missing
       at pkgs/development/python-modules/pyspark/default.nix:69:17:
           68|     ];
           69|     pipelines = finalAttrs.optional-dependencies.connect ++ finalAttrs.optional-dependencies.sql;
             |                 ^
           70|     sql = [
```
