From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clarify `meta.platforms` advice for new packages in pkgs/README.md#meta-attributes
Date: Sun, 22 Nov 2026 00:09:00 +0000
Message-ID: <591528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591528
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, [pkgs/README.md#meta-attributes](https://github.com/NixOS/nixpkgs/blob/8c4d73eceb6ebfc5ba90aa6f1f035bf394c7967d/pkgs/README.md#meta-attributes) lists 5 things to check for when writing a new package:
- `meta.description`
- `meta.license`
- `meta.sourceProvenance`
- `meta.mainProgram`
- `meta.maintainers`

Then, hidden at the bottom under "Reviewing contributions", [pkgs/README.md#new-packages](https://github.com/NixOS/nixpkgs/blob/8c4d73eceb6ebfc5ba90aa6f1f035bf394c7967d/pkgs/README.md#new-packages) _adds_ to that list `meta.platforms` without giving any advice to contributors for what to set it to.

This leads to me bothering reviewers with little mistakes that could have been corrected ahead-of-time: https://github.com/NixOS/nixpkgs/pull/591453#discussion_r4655425485. I'd write some advice there myself... but I'm kinda clueless as to the "best practices" in that area (sorry @keenanweaver 😅). The most I can find is from the Nixpkgs Manual:
> In general it is preferable to set `meta.platforms = lib.platforms.all` and then exclude any platforms on which the package is known not to build.

Is it enough to just say "always default to `platforms.all` unless you know otherwise" as the advice? I was under the assumption that most packages wouldn't build on Darwin/etc. unless special care was taken, but I could be completely wrong! (especially for languages with more modern build systems)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591528
