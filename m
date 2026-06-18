From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Thu, 18 Jun 2026 15:32:34 +0000
Message-ID: <532737.c4743567201@nixpkgs.nixlore.dev>
In-Reply-To: <532737@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737#issuecomment-4743567201
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so if you build from source, nix builds all input derivations so I can see why this is indeed an issue.

I believe it can be useful to keep references to the python env  python3Env since the env is not passed by the user but created by the wrapper and some neovim users may want to access it at eval time.

Current interface allows to chain configs `neovim.overrideAttrs({ withPython3 = true; }).overrideAttrs({ withRuby = true; })`.

Maybe the interpreters could be null instead when disabled, aka:

```
python3Env = optionalDrvAttr finalAttrs.withPython3 ...
```
