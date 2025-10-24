From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: unconditionally add .override
Date: Fri, 24 Oct 2025 22:28:42 +0000
Message-ID: <455362.c3445108249@nixpkgs.nixlore.dev>
In-Reply-To: <455362@nixpkgs.nixlore.dev>
References: <455362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455362#issuecomment-3445108249
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still accurate? https://github.com/NixOS/nixpkgs/pull/366593#issuecomment-3445062723 seems to contradict.

`staging` contains the breaking commit but not yet the fixing one
```
$ git checkout staging
$ git rev-parse HEAD
ed14c53d9e2c95dc22a6283d3537699d643a8d26
$ git log | grep -i buildPython | head -n 8
    buildPython*: bring back buildPython*.override (#366593)
    buildPython*: bring back buildPython*.override
    and unshadow `buildPython*.override`.
    This makes it possible to override the dependencies of buildPython*.
    E.g., `buildPythonPackage.override { unzip = unzip-custom; }`
    returns a derived version of `buildPythonPackage` with
    buildPythonPackage: Enable direct attribute overriding via overrideAttrs (the non-staging ones) (#376372)
    python3Packages.buildPythonPackage: remove ineffective outputs cleanAttrs

$ git checkout master
$ git rev-parse HEAD
a811a240963a40a979ec7fcdbf75305d35a3f20b
$ git log | grep -i buildPython | head -n 8
    Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })` (#271762)
    buildPython*: warn about deprecated argument stdenv
    warn about the use of buildPython*'s deprecated argument `stdenv`.
    doc: document buildPython* stdenv overriding via <function>.override
    python3Packages.torch: specify custom stdenv by overriding buildPythonPackage
    buildPython*: allow stdenv customization through <function>.override
    buildPython*: bring back buildPython*.override (#366593)
    buildPython*: bring back buildPython*.override
```
