From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: move to pkgs/by-name
Date: Mon, 31 Aug 2026 18:21:28 +0000
Message-ID: <558134.c5482618341@nixpkgs.nixlore.dev>
In-Reply-To: <558134@nixpkgs.nixlore.dev>
References: <558134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558134#issuecomment-5482618341
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres


I _think_ it is trivial to move Emacs proper, such as `emacs` and `emacs-nox`, to by-name and doing it does not need any hack.

So presumably you mean moving Emacs lisp packages, such as `emacs.pkgs.eglot`, to by-name.  One big motivation of doing so is to allow maintainers of each Emacs lisp packages to merge PRs of their packages with the help of `@NixOS/nixpkgs-merge-bot`[^1].  The hack used by libretro here fails to achieve that goal, at least with the current implementation[^2] of `@NixOS/nixpkgs-merge-bot`.  So I do not think it is a good idea to move Emacs lisp packages to by-name using this hack.  But maybe there are other by-name benefits that I missed which justify doing so?

FYI, [this issue][6] tracks package set support of by-name.

---

BTW, @thiagokokada and @igorcafe, the [errors][2] you see are because currently CI [ignores][4] packages that are not built on hydra.  Download the "maintainers" CI artifact and you will see it does not contain the "libretroPackages" package.  Removing [`hydraPlatforms = [ ];`][5] should fix it.

[^1]: The motivation of moving libretro is similar[1].  I am not quite sure if "other users" there mean "maintainers of each libretro packages" or lib.teams.libretro.
[^2]: It assumes "package" to be [the 3rd element][3] in the file path, for example in pkgs/by-name/em/emacs/epkgs/eglot/package.nix the "package" is "emacs".  As a result, it assumes maintains of the package is maintainers of "emacs", not maintainers of "eglot".

[1]: https://github.com/NixOS/nixpkgs/pull/522287#issue-4487984847
[2]: https://github.com/NixOS/nixpkgs/pull/558360#issuecomment-5479132672
[3]: https://github.com/NixOS/nixpkgs/blob/339f3819d8c5a14afd8fc83fc1b09e78bfac01e4/ci/github-script/merge.js#L19-L28
[4]: https://github.com/NixOS/nixpkgs/issues/441210
[5]: https://github.com/NixOS/nixpkgs/blob/fd7f8479f7d05a18d8dc7c56ef8c62a8c57cf704/pkgs/by-name/li/libretroPackages/package.nix#L25
[6]: https://github.com/NixOS/nixpkgs-vet/issues/31
