From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule doesn't work in modules with old semantics + up-to-date dependencies
Date: Sun, 05 Apr 2026 12:08:46 +0000
Message-ID: <506926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506926
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been [affecting people from time to time](https://discourse.nixos.org/t/solved-buildgomodule-predeclared-any-requires-go1-18-or-later/41575) and I wanted to at least have a conversation about a proper fix... Basically, when a module simultaneously targets language < 1.17 but has dependencies that target > 1.17, then it can be built with `-mod=readonly` but not always with `-mod=vendor` (the dependencies are compiled with 1.16). Golang acknowledges this was a mistake but their stance is that [this cannot be fixed now](https://github.com/golang/go/issues/78533#issuecomment-4188652860) and that distros should not be using vendoring as a build strategy to begin with. For more details about why that happens, you can read my writeup on the linked golang issue.

Maybe we don't really need to do anything, since this mostly affects projects that are receiving security patches (hence dependency upgrades that require Go 1.17+) but not new features (hence they are not taking the effort to migrate their code to newer language versions). And as time passes, less and less projects will use such old language versions. But for those that we *do* want to package, it still feels wrong to go to upstream wanting to upgrade their code to 1.17 when they're doing nothing wrong and their code builds with modern Go versions, just not with vendoring.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506926
