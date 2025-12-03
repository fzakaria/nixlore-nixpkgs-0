From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beets: revert "make ffmpeg overridable"
Date: Wed, 03 Dec 2025 19:35:19 +0000
Message-ID: <467573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467573
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR reverts NixOS/nixpkgs#467015, here's why:

`ffmpeg` is not the only top-level package that is used in `beets`' expression. Overriding `beets` is documented in `python-packages/beets/default.nix`, and in general should be done by overriding `python3.pkgs.beets` and not top-level `beets`. Treating `ffmpeg` specially in the top-level expression is odd and inconsistent with the others. See discussion at:

- https://github.com/NixOS/nixpkgs/pull/454559

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467573
base-commit: d4ee79d20fb77dbe1d52a01fec082eb518af1c57
