From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Sun, 03 May 2026 19:22:19 +0000
Message-ID: <507670.rc3178633873@nixpkgs.nixlore.dev>
In-Reply-To: <507670.rc3171961716@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev> <507670.rc3171961716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#discussion_r3178633873
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casatasks/default.nix b/pkgs/development/python-modules/casatasks/default.nix

Usually pyproject mode can fall back to use setup.py:

https://github.com/NixOS/nixpkgs/blob/f8f04a972e3c53148fb9d28f6fb6fb227659ce99/doc/languages-frameworks/python.section.md#L174-L183

I made a quick attempt and didn't get it to work for casatasks, it failed with:

```
error: package directory 'build/lib.linux-x86_64-3.13/casatasks' does not ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
```

and then if you work around that

```
setup.py: error: unrecognized arguments: --dist-dir /build/casa6/casatasks/dist/.tmp-8l01dctv
```
