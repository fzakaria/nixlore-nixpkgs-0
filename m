From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: 2.51.1 -> 2.52.0
Date: Wed, 26 Nov 2025 06:25:50 +0000
Message-ID: <463861.c3579458737@nixpkgs.nixlore.dev>
In-Reply-To: <463861@nixpkgs.nixlore.dev>
References: <463861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463861#issuecomment-3579458737
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this introduced a minor eval failure in `master`:

```
$ nix-instantiate -A python3Packages.ray.optional-dependencies.llm
error:
       … while calling the 'foldl'' builtin
         at pkgs/development/python-modules/ray/default.nix:184:11:
          183|     ];
          184|     llm = lib.unique (
             |           ^
          185|       [

       … while evaluating the attribute 'optional-dependencies.audio'
         at pkgs/development/interpreters/python/mk-python-derivation.nix:418:11:
          417|           dependencies
          418|           optional-dependencies
             |           ^
          419|           ;

       error: attribute 'audio' missing
       at pkgs/development/python-modules/ray/default.nix:199:10:
          198|       ++ self.serve
          199|       ++ vllm.optional-dependencies.audio
             |          ^
          200|     );
```
