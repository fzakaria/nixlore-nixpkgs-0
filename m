From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: v0.27.1 -> v0.29.3
Date: Tue, 23 Dec 2025 10:08:49 +0000
Message-ID: <471957.r3607438376@nixpkgs.nixlore.dev>
In-Reply-To: <471957@nixpkgs.nixlore.dev>
References: <471957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471957#pullrequestreview-3607438376
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do not have issues with the pnpm deps anymore however it looks like the substitution done L123 requires some adjustments:
```
karakeep> substituteStream() in derivation karakeep-0.29.3: WARNING: pattern RELEASE= doesn't match anything in file '/nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep/karakeep'
karakeep> patching script interpreter paths in /nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep/karakeep
karakeep> /nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep/karakeep: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
karakeep> substituteStream() in derivation karakeep-0.29.3: WARNING: pattern NODEJS= doesn't match anything in file '/nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep/migrate'
karakeep> patching script interpreter paths in /nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep/migrate
```

```
$ ./results/karakeep-x86_64-linux/bin/karakeep --version
0.27.1
```
