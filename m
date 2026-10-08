From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {dftd4,multicharge,simple-dftd3}: allow ILP64 math
Date: Thu, 08 Oct 2026 09:18:04 +0000
Message-ID: <571347.c6056713205@nixpkgs.nixlore.dev>
In-Reply-To: <571347@nixpkgs.nixlore.dev>
References: <571347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571347#issuecomment-6056713205
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good except for `tblite`, where most tests SEGFAULT.
tested with:
```
nix-build --arg overlays '[(self: super: { blas = super.blas.override {isILP64=true;}; lapack = super.lapack.override {isILP64=true;};})]' -A tblite
```
