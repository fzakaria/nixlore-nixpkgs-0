From: "kivikakk" <kivikakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: add support for removing target config
Date: Fri, 01 Aug 2025 01:36:16 +0000
Message-ID: <429770.c3141857648@nixpkgs.nixlore.dev>
In-Reply-To: <429770@nixpkgs.nixlore.dev>
References: <429770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429770#issuecomment-3141857648
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't love that Elixir uses application-level config for dep compile-time config, but would it be better to fix mix2nix by doing something similar?

Essentially, I planned to use this _in_ `mix2nix`, but perhaps it'd be better to have it use `appConfigPath = ./config;` or similar anyways? I kind of want to avoid having the app-level config have any chance of polluting the dependencies at all.

> As-is, with mix2nix how do you override config for deps that require you to do so?

The problem is a bit backwards with mix2nix — some dependencies (encountered [here](https://github.com/dashbitco/lazy_html/pull/11)) have their own `config/`, intended only for use while developing the library, which mix2nix is (mistakenly) honouring and building into the dependency. As a result, I end up with compile-time/runtime configuration value mismatches. The workaround choices end up being:

1. If the declared config is OK, declare it in my own app so the runtime value matches.
2. If not, get it out of there some other way, e.g.

   ```nix
   import ./mix2nix-output.nix {
     inherit lib beamPackages;
     overrides = final: prev: {
       offending_dep = prev.offending_dep.overrideAttrs {
         prePatch = ''
           rm -rf config
           mkdir config
         '';
         # Or use appConfigPath = <whatever>;.
       };
     };
   }
   ```
