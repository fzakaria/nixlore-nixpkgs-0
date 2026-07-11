From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: relax landlock sandboxing for tar.bz2 compat
Date: Sat, 11 Jul 2026 16:40:04 +0000
Message-ID: <540742.c4947779925@nixpkgs.nixlore.dev>
In-Reply-To: <540742@nixpkgs.nixlore.dev>
References: <540742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540742#issuecomment-4947779925
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! Verified with:
```nix
  nixpkgs.overlays = [
    (final: prev: {
      python314Packages = prev.python314Packages.overrideScope (
        pyFinal: pyPrev: {
          patool = pyPrev.patool.override {
            file = prev.file.overrideAttrs {
              # Work around too strict landlock hardening
              # https://bugs.astron.com/view.php?id=785
              postPatch = ''
                substituteInPlace src/landlock.c --replace-fail \
                  "LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR" \
                  "LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR | LANDLOCK_ACCESS_FS_EXECUTE"
              '';
            };
          };
        }
      );
    })
  ];
```
All `patool` tests pass successfully, so this will fix https://github.com/NixOS/nixpkgs/issues/540025.
