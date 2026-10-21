From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emgucv, uvtools: 5.0.0, 7.1.2
Date: Wed, 21 Oct 2026 16:21:32 +0000
Message-ID: <576909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576909
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates EmguCV to 5.0.0 and UVtools to 7.1.2 (initially 7.1.0; bumped to 7.1.2, which still uses Emgu.CV 5.0.0).

UVtools 7.1.x requires Emgu.CV 5 and now declares platform mini runtimes across multiple lines. The package keeps using libcvextern.so built from source by emgucv, removes the prebuilt runtime references, and regenerates its NuGet lockfile.

Tested on x86_64-linux:
- nix build -L .#emgucv (includes cvextern_test)
- nix build -L .#uvtools (7.1.2: 482/482 upstream tests pass, UVtoolsCmd --version reports 7.1.2)
- nixpkgs-review wip — 2 packages built: emgucv, uvtools

AI assistance disclosure: Codex (GPT-5) assisted with implementing the update and running the checks above. Claude Code (claude-opus-5-5) did the bump to 7.1.2 (version, hash, regenerated deps.json) and re-ran the build and nixpkgs-vet; both are recorded as `Assisted-by:` trailers on the commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576909
base-commit: 576a81c68568e0bd7a58413a111909241c3998df
