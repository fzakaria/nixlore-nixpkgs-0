From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Thu, 07 May 2026 07:54:57 +0000
Message-ID: <494239.rc3199796013@nixpkgs.nixlore.dev>
In-Reply-To: <494239.patch.d4e7b4faabbd@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev> <494239.patch.d4e7b4faabbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#discussion_r3199796013
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-umd/package.nix b/pkgs/by-name/tt/tt-umd/package.nix

```suggestion
    python3.pkgs.nanobind
```

it fail with 
```
tt-umd> CMake Error at cmake/CPM.cmake:728 (message):
tt-umd>   CPM: nanobind not found via find_package(nanobind 2.10.2)
```

but this can be fixed by switching `pyproject = true;` to `false` in `python3.pkgs.nanobind`, to build nanobind with cmake instead of scikit-build (which IMO should not be used in nixpkgs, as plain cmake is just better)

anyways, I think we should avoid having `pkgs.python3.pkgs.nanobind` + `pkgs.nanobind`, especially on potentially different versions.
