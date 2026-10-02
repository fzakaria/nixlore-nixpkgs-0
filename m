From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol-db: 20260922 -> 20260928
Date: Fri, 02 Oct 2026 07:58:20 +0000
Message-ID: <568517.r5389488339@nixpkgs.nixlore.dev>
In-Reply-To: <568517@nixpkgs.nixlore.dev>
References: <568517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568517#pullrequestreview-5389488339
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized, that `ddccontrol-dbgen` is sourced from `ddccontrol` repo. Hence this PR had to be substantially rewritten. Instead of explaining how to do it, and also due to the fact I'm the official maintaimer of these packages, I just went ahead and did it locally, and already pushed. Since you are new to Nix, and you seem to be kin to learn, I'll tell you the guiding principles that led me to what I rewrote:

- Never copy-paste attributes between packages - `meta` and `src` of `ddccontrol` are basically copy-pasted to `ddccontrol-dbgen`, and they can be `inherit`ed.
- I know that the `version` of `ddccontrol-dbgen` is specified as [`0.1.0` in the `Cargo.toml` file there](https://github.com/ddccontrol/ddccontrol/tree/3.4.0/crates/ddccontrol-dbgen), but I think it is not very meaningful, and I'd prefer to stick with the `ddccontrol` repository's Git tag as the version.
- `cargoDeps` can be used instead of `cargoHash`, for `buildRustPackage` too, and it is already available in `ddccontrol`'s expression.

One last thing: As a PR branch name, don't use `nixpkgs-unstable`. That is an existing Nixpkgs branch that is used for Non-NixOS users, see:

https://nixos.org/manual/nixpkgs/unstable/#overview-of-nixpkgs
