From: "nmoya" <nmoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpinball: init at 10.8.1-unstable-2026-06-15
Date: Sun, 12 Jul 2026 01:06:47 +0000
Message-ID: <532518.c4949422067@nixpkgs.nixlore.dev>
In-Reply-To: <532518@nixpkgs.nixlore.dev>
References: <532518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532518#issuecomment-4949422067
X-GitHub-Login: nmoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friendly bump for review.

This is a new package for the Linux Visual Pinball X standalone player. It builds from source, installs one public executable (`vpinball`), and includes a smoke test under `passthru.tests`.

I have tested locally on `x86_64-linux` with:
```sh
NIXPKGS_ALLOW_UNFREE=1 nix-build -A vpinball.passthru.tests.smoke --no-out-link
SDL_VIDEODRIVER=dummy SDL_AUDIODRIVER=dummy ./result/bin/vpinball -h
nixpkgs-review pr 532518
```

The package is marked with mixed licensing because upstream is migrating to GPLv3+ while some files may still be under the older noncommercial license. Would someone be willing to review this?
