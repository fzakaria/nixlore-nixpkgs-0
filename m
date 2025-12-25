From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-rust: fix python version inconsistency
Date: Thu, 25 Dec 2025 11:17:58 +0000
Message-ID: <473299.c3691336689@nixpkgs.nixlore.dev>
In-Reply-To: <473299@nixpkgs.nixlore.dev>
References: <473299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473299#issuecomment-3691336689
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that the change caused the eval failure for `pkgsLLVM.python3Packages.setuptools-rust` in `staging` and `staging-next` as:

```
$ nix-instantiate -A pkgsLLVM.python3Packages.setuptools-rust
error:
       … while evaluating the attribute 'drvPath'
         at lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while evaluating the attribute 'drvPath'
         at lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { }
```
