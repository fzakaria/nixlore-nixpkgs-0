From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "texlive: add historic TeX mirrors to mirrors.nix"
Date: Wed, 17 Jun 2026 23:32:19 +0000
Message-ID: <532817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532817
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#518480

Touching the mirror list for fetchurl causes a world rebuild.

```
$ git checkout 77456b834919be3e6e8ed00bd26eebd32046dc8e
$ nix-instantiate -A hello
/nix/store/rkpd5n618zqd8q5f4d0qxgjr64i4z586-hello-2.12.3.drv
$ git checkout HEAD~1
$ nix-instantiate -A hello
/nix/store/rd86bi6mw84brmj6yxdf4ihd1x7qhri6-hello-2.12.3.drv
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532817
base-commit: 89ccddc4c5565410c9c5c81eef193c93e6eda92a
