From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 2.7.2 -> 3.3.13
Date: Sat, 07 Nov 2026 11:41:00 +0000
Message-ID: <581890.r5811970796@nixpkgs.nixlore.dev>
In-Reply-To: <581890@nixpkgs.nixlore.dev>
References: <581890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581890#pullrequestreview-5811970796
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build this, but I don't seem to be able to run it; the package tries to load config files from the nix store path and store its database there too, so it throws an error.
```
[2026-11-07T11:33:04.895] [ERROR] server - Error: Storage(Io(Os { code: 2, kind: NotFound, message: "No such file or directory" }))
    at Rusty_db.init (file:///nix/store/p97n41ds1l1wj7k0dg76l6b3rm7dqj1z-etherpad-lite-3.3.13/lib/etherpad-lite/node_modules/.pnpm/ueberdb2@6.1.18_@elastic+elasticsearch@9.5.1_supports-color@8.1.1__async@3.2.6_cassandr_82823cb61561800eae7c131aad1120f6/node_modules/ueberdb2/dist/rusty_db-90_S-z-w.js:28:13)
    at Database$1.init (file:///nix/store/p97n41ds1l1wj7k0dg76l6b3rm7dqj1z-etherpad-lite-3.3.13/lib/etherpad-lite/node_modules/.pnpm/ueberdb2@6.1.18_@elastic+elasticsearch@9.5.1_supports-color@8.1.1__async@3.2.6_cassandr_82823cb61561800eae7c131aad1120f6/node_modules/ueberdb2/dist/index.js:183:24)
    at Database.init (file:///nix/store/p97n41ds1l1wj7k0dg76l6b3rm7dqj1z-etherpad-lite-3.3.13/lib/etherpad-lite/node_modules/.pnpm/ueberdb2@6.1.18_@elastic+elasticsearch@9.5.1_supports-color@8.1.1__async@3.2.6_cassandr_82823cb61561800eae7c131aad1120f6/node_modules/ueberdb2/dist/index.js:533:17)
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async Object.exports.init (/nix/store/p97n41ds1l1wj7k0dg76l6b3rm7dqj1z-etherpad-lite-3.3.13/lib/etherpad-lite/src/node/db/DB.ts:43:3)
    at async Object.exports.start (/nix/store/p97n41ds1l1wj7k0dg76l6b3rm7dqj1z-etherpad-lite-3.3.13/lib/etherpad-lite/src/node/server.ts:174:5)
```
I tried passing `--settings`, but it didn't seem to pick up my changes despite saying it did, but perhaps I'm just not familiar with it.

Overall, there are a few more things I noticed that should probably be changed, perhaps in a future PR:
- the update checker should be disabled, since users can't do anything about it
- pnpm is in the path for installing plugins I suppose? Where are those installed to? It can't be to the nix store since that is read-only. Perhaps it might be the time to create a NixOS module for this package too

Also, could you once again update this to the latest version? And fix merge conflicts?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581890`
Commit: `b39c02363ede2d5fdc9fab168d2e2e063139e8b8`

---
### `x86_64-linux`

  ✅ 1 package built:

- etherpad-lite
