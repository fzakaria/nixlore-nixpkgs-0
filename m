From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages: remove unneeded build inputs hack
Date: Fri, 27 Feb 2026 15:57:19 +0000
Message-ID: <494598.c3973708632@nixpkgs.nixlore.dev>
In-Reply-To: <494598@nixpkgs.nixlore.dev>
References: <494598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494598#issuecomment-3973708632
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, i'll handle the strictDeps in another PR. looks like that was unrelated to this change and just needs some overrides. 

The `lua55Packages` failures are existing though 

```
hydra-check --channel master --arch x86_64-linux lua55Packages.lua-rtoml
Build Status for lua55Packages.lua-rtoml.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.lua-rtoml.x86_64-linux
✖ (Failed)  lua5.5-lua-rtoml-0.2-0  2026-02-24  https://hydra.nixos.org/build/322352457
✖ (Failed)  lua5.5-lua-rtoml-0.2-0  2026-02-06  https://hydra.nixos.org/build/321065315
✖ (Failed)  lua5.5-lua-rtoml-0.2-0  2026-02-05  https://hydra.nixos.org/build/319965756

Links:
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.lua-rtoml.x86_64-linux/all (all builds)
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.lua-rtoml.x86_64-linux/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.lua-rtoml.x86_64-linux/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...
Error: HTTP status client error (404 Not Found) for url (https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.lua-rtoml.x86_64-linux/latest-finished)
╭─    ~/Documents/github/nixpkgs   lua-inputs ≡  15 .......................................................................................................................................................................................................... NO VERSION   1.22s    1  11:42:28 AM
╰─ hydra-check --channel master --arch x86_64-linux lua55Packages.tiktoken_core
Build Status for lua55Packages.tiktoken_core.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.tiktoken_core.x86_64-linux
✖ (Failed)  lua5.5-tiktoken_core-0.2.5-1  2026-02-24  https://hydra.nixos.org/build/322352669
✖ (Failed)  lua5.5-tiktoken_core-0.2.5-1  2026-02-06  https://hydra.nixos.org/build/321065340
✖ (Failed)  lua5.5-tiktoken_core-0.2.5-1  2026-02-05  https://hydra.nixos.org/build/319965987

Links:
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.tiktoken_core.x86_64-linux/all (all builds)
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.tiktoken_core.x86_64-linux/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.tiktoken_core.x86_64-linux/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...
Error: HTTP status client error (404 Not Found) for url (https://hydra.nixos.org/job/nixpkgs/unstable/lua55Packages.tiktoken_core.x86_64-linux/latest-finished)
```
