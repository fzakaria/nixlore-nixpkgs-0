From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Sat, 05 Sep 2026 08:09:30 +0000
Message-ID: <556047.c5550493915@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#issuecomment-5550493915
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure chain of `convertx`: `convertx` -> `calibre 9.14.0` -> `piper-tts 1.7.0` -> `python3Packages.pyopenjtalk-plus 0.4.1.post9`.

`python314Packages.pyopenjtalk-plus 0.4.1.post9` init'ed after this PR but before the `nixpkgs-review-pha` run triggered by me for Bun 1.4.1. The #556403 that introduced `pyopenjtalk-plus` is **AI-assisted slop**, and original maintainers **have never tested on `aarch64-linux`** throughout its lifetime, breaks on `aarch64-linux` in practice (same as `cyberstrike`). Issue: #560140.

Bun 1.4.1 update is innocent. `convertx` build on `aarch64-linux` will fail on any version of Bun due to `pyopenjtalk-plus` poison.
