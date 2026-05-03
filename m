From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-web-calendar: 1.49 -> 1.51
Date: Sun, 03 May 2026 11:23:31 +0000
Message-ID: <507585.c4366045718@nixpkgs.nixlore.dev>
In-Reply-To: <507585@nixpkgs.nixlore.dev>
References: <507585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507585#issuecomment-4366045718
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says c7e226a9c6e016b3045e0c06b1e75e6308dacd95 `python3Packages.requests-cache: 1.2.1 -> 1.3.1` broke the eval of `pypy310Packages.requests-cache.optional-dependencies.all` on `master` as:

```
$ nix eval --impure --expr 'with import ./. {}; pypy310Packages.requests-cache.optional-dependencies.all or "NONE"'
error:
       … while evaluating the attribute 'requests-cache.optional-dependencies.all'
         at pkgs/development/python-modules/requests-cache/default.nix:63:5:
           62|     yaml = [ pyyaml ];
           63|     all = [
             |     ^
           64|       orjson

       … while calling the 'concatLists' builtin
         at lib/lists.nix:2087:27:
         2086|   */
         2087|   concatAttrValues = set: concatLists (attrValues set);
             |                           ^
         2088|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'optional-dependencies' missing
       at pkgs/development/python-modules/requests-cache/default.nix:67:46:
           66|     ]
           67|     ++ lib.concatAttrValues (lib.removeAttrs finalAttrs.optional-dependencies [ "all" ]);
             |                                              ^
           68|   };
```
