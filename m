From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI/eval: include packages ignored by hydra
Date: Mon, 08 Sep 2025 14:01:18 +0000
Message-ID: <441210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441210
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the eval workflow only looks at packages that hydra will build (per platform).

This makes sense, as the resulting "rebuild count" seen in labels and elsewhere is typically used to judge whether a PR is fit for master or should instead go to staging.

However there are other scenarios where we may wish to know the "full" rebuild count, or validate all packages still eval, etc. For example, when running nixpkgs-review against a PR or when trusting the `PR/eval` job to sanity check a simple PR.

This has come up a few times, for example regarding `vimPlugins` (https://github.com/NixOS/nixpkgs/pull/438906) and `ocamlPackages` (https://github.com/NixOS/nixpkgs/pull/441127#issuecomment-3265723275), so I'm opening this issue to track and discuss solutions.

---

I'd propose we extend the eval report to include numbers filtered by `lib.meta.availableOn` **and** also numbers filtered by `hydraPlatforms`.

Additionally, we could extend the labels to have describe both rebuilds **and** hydra rebuilds. Either always, or only when those numbers differ.

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441210
