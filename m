From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: master-1104-5dcfa79 -> master-1133-52491bd
Date: Thu, 26 Nov 2026 19:54:19 +0000
Message-ID: <593711.c7202083320@nixpkgs.nixlore.dev>
In-Reply-To: <593711@nixpkgs.nixlore.dev>
References: <593711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593711#issuecomment-7202083320
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Who OK'd those `version`s… :sob:

https://github.com/NixOS/nixpkgs/blob/d720775605bb25de01f70d878f6979abc315578c/pkgs/README.md#versioning

> These are the guidelines for the `version` attribute of a package:
>
> - It _must_ start with a digit.
>   This is required for backwards-compatibility with [how `nix-env` parses derivation names](https://nix.dev/manual/nix/latest/command-ref/nix-env#selectors).
>
>   Example: `"0.3.1rc2"` or `"0-unstable-1970-01-01"`
>
> - If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit.
>   The date _must_ be in `"YYYY-MM-DD"` format.
>
>   Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
>
> - If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning or tagging scheme - then the latest upstream version in the above schema should be `0`.
>
>   Example: Given a project that has no tags or released versions at all, or applies versionless tags like `latest` or `YYYY-MM-DD-Build`, a commit authored on March 15, 2022 would have `version = "0-unstable-2022-03-15"`.

https://github.com/user-attachments/assets/5c267993-9e95-4340-adc7-eba6c1fa3526

We should not be using these tags, they're worthless. This needs a switch to some updater that fetches `rev`s (`unstableGitUpdater` w/ `hardcodeZeroVersion`, or however you do that with `nix-update-script`) and `0-unstable-2026-11-26` as its `version`…
