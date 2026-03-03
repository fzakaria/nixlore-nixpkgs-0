From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swi-prolog: 9.2.9 -> 10.0.2
Date: Tue, 03 Mar 2026 11:04:14 +0000
Message-ID: <484079.c3990271882@nixpkgs.nixlore.dev>
In-Reply-To: <484079@nixpkgs.nixlore.dev>
References: <484079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484079#issuecomment-3990271882
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin I've cherry picked the commits from this PR and mine (https://github.com/NixOS/nixpkgs/pull/489365) into a [branch](https://github.com/NixOS/nixpkgs/compare/master...daniel-fahey:nixpkgs:test/terminusdb-swi-prolog-10):

they build together
```bash
STORE_PATH=$(
  nix build --no-link --print-out-paths \
    github:daniel-fahey/nixpkgs/test/terminusdb-swi-prolog-10#terminusdb \
    | tee /dev/tty
)
# /nix/store/sqgd6k31hg78rvnk4fk8ynhz10pif6fg-terminusdb-12.0.4
```
and TerminusDB is using SWI-Prolog 10 (to confirm)
```bash
nix-store --query --requisites "$STORE_PATH" | grep swi-prolog
# /nix/store/8xmrkn01x56kwv84d60chddz83pr268i-terminusdb-swi-prolog-10.0.1
```
