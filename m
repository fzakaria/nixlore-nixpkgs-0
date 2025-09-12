From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "pdf2htmlex: init at 0.18.8.rc1"
Date: Fri, 12 Sep 2025 11:52:20 +0000
Message-ID: <442351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442351
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#433307

This PR has several problems mentioned in the original PR. Especially that it introduces a very old version of `poppler` with many vulnerabilities. This is not a good package for Nixpkgs in it's current state

> * Any package that immediately would need to be tagged with meta.knownVulnerabilities is unlikely to be fit for nixpkgs.
> * Any package depending on a known-vulnerable library should be considered carefully.
> 
> \- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

Let's revert for now, because the package is only in-tree for a few hours. We're happy to re-introduce the package once the dependency on the vulnerable library is removed (the library dependency is updated).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442351
base-commit: 7f027734796bce87df561a57eab9b93b59a375d5
