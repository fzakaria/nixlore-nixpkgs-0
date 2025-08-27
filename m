From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.packagesFromDirectory`: restore `recurseIntoDirectory` argument
Date: Wed, 27 Aug 2025 17:58:29 +0000
Message-ID: <437251.c3229193867@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251#issuecomment-3229193867
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the interface as it is right now is quite good, exposing a `recurseIntoDirectory` function would make it harder to use. I've opened an alternative fix for the issue you described in #437426

Fundamentally, the thing this change is fixing is the other of the two **regressions** in #392800. It is a regression to delete an argument from a library function, especially if there is no replacement for the use case of not wanting to make a new scope for every directory. On that basis, it needs to be reverted and a more deliberate design discussed.

`recurseIntoDirectory` is a generalization of the concept of how scopes work in this function and `newScope` is a strict reduction in power if you e.g. want one directory to have a scope but not the other as it cannot be selective; perhaps that sort of behaviour should be implemented as a `default.nix` or something that overrides the behaviour per-directory to put the behaviour more local to the relevant code. Architecture wise, this function was invented for *and was contributed from* a complex Nix codebase with 16kLOC that has many requirements similar to those of nixpkgs and that codebase was broken by #392800 for two separate reasons.
