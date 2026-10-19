From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314FreeThreading.pkgs.boost: fix build
Date: Mon, 19 Oct 2026 22:50:30 +0000
Message-ID: <575076.r5578694550@nixpkgs.nixlore.dev>
In-Reply-To: <575076@nixpkgs.nixlore.dev>
References: <575076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575076#pullrequestreview-5578694550
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Potentially more of these though:

```
pkgs/by-name/hp/hplip/package.nix:      "PYTHONEXECDIR=${out}/lib/python${lib.versions.majorMinor python3Packages.python.version}/site-packages"
pkgs/by-name/si/simgrid/package.nix:      mkdir -p $python/lib/python${lib.versions.majorMinor python3.version}/site-packages/
pkgs/by-name/si/simgrid/package.nix:      cp ./lib/simgrid.cpython*.so $python/lib/python${lib.versions.majorMinor python3.version}/site-packages/
pkgs/development/python-modules/alive-progress/default.nix:    mkdir -p $out/share/doc/python${python.pythonVersion}-$pname-$version/
pkgs/development/python-modules/alive-progress/default.nix:    mv $out/LICENSE $out/share/doc/python${python.pythonVersion}-$pname-$version/
pkgs/development/python-modules/cx-freeze/default.nix:        "'python/lib/python${lib.versions.majorMinor python.version}/site-packages/'"
pkgs/development/python-modules/django-taggit/default.nix:      --replace-fail 'os.path.dirname(__file__), ".."' "\"$out/lib/python${lib.versions.majorMinor python.version}/site-packages/\""
pkgs/os-specific/linux/minimal-bootstrap/python/default.nix:    strip --strip-unneeded $out/bin/python${lib.versions.majorMinor version} $out/lib/python*/lib-dynload/*.so || true
```

Reviewed-by: andersk <andersk@users.noreply.github.com>
