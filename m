From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: only install .app bundles on Darwin
Date: Mon, 16 Mar 2026 23:09:54 +0000
Message-ID: <499908.c4071226596@nixpkgs.nixlore.dev>
In-Reply-To: <499908@nixpkgs.nixlore.dev>
References: <499908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499908#issuecomment-4071226596
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I ran `nixpkgs-review` on `aarch64-darwin`, but it did not finish cleanly on my machine, and the failures do not appear to be caused by this PR.

I first had to rerun with a relaxed sandbox because `nodejs-slim-20.20.1.drv` requires `sandbox = relaxed` in this environment. After that, the remaining failures were in reverse-dependent Tauri apps, where Clang tried to write module cache files under `/homeless-shelter/.cache/clang/...` and failed before this PR's install-hook change was reached.

So at this point, the review issues look environment- or dependency-related rather than a regression from this PR.
