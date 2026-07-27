From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Mon, 27 Jul 2026 10:56:46 +0000
Message-ID: <544112.c5090453449@nixpkgs.nixlore.dev>
In-Reply-To: <544112@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#issuecomment-5090453449
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various comments stripped from the code, I'll leave them here for future reference.

**Known issues**

```nix
/*
  Known issues :
  - The "Back to Scholarsome" button and the API examples in /handbook/api/ both show `http://undefined` as base url.
    Docusaurus would need the url to be known at build time, but this nix package can't know it in advance.
    And it seems like dynamic base URLs aren't supported, see : https://github.com/facebook/docusaurus/issues/448.
*/
```

**Why this revision ?**

```nix
    # Redis fails to authenticate when `--requirepass` is in effect. The fix is found
    # in https://github.com/hwgilbert16/scholarsome/issues/161, but hasn't been included in v1.2.0.
    rev = "d7fbe9b43c49685b37f3b1fb7d24bf30ff4be2a1";
    hash = "sha256-+7No2LV639Jd0SaFQphkqdSoDRrMNdEvu4hT2rdG1P4=";
```

**About `package-lock.json`**

```nix
  # Had to regenerate the `package-lock.json` for multiple reasons :
  #   [1] Getting buildNpmPackage to install the dependencies without failing with ENOTCACHED
  #   [2] Getting the package to build
  #   [3] Getting the package to build on a newer nodejs version (nodejs_26)
  #
  # Steps (inside a `nix shell nixpkgs#nodejs_26`) :
  #   $ npm install better-sqlite3@latest --save-prod --legacy-peer-deps
  #     > Reason [3]
  #     > Not sure this is necessary, but node will complain about not being able
  #     > to build nor find prebuilt better-sqlite3 binaries for all subsequent
  #     > steps, but upgrading solves it. Gives `^12.11.1` as of writing.
  #   $ npm install @types/quill@2.0.10 --legacy-peer-deps --save-prod
  #     > Reason [2]
  #     > This is already a devDependency, but we want to move it to prod dependencies ;
  #     > it is needed at build time, but is otherwise stripped by `NODE_ENV = "production"` => `--omit=dev`.
  #   $ npm upgrade jwa --legacy-peer-deps
  #     > Reason [3]
  #     > It is not a direct dependency, but we need to update it to v1.4.2,
  #     > see https://github.com/auth0/node-jsonwebtoken/issues/992#issuecomment-2858355563.
  #     > It will otherwise fail with `SlowBuffer.prototype.equal; Cannot read properties of undefined (reading 'prototype')`.
  #
  #   $ rm package-lock.json
  #   $ npm install --package-lock-only --legacy-peer-deps
  #     > Regenerate a clean (much shorter) version of package-lock.json
  #   $ nix run github:jeslie0/npm-lockfile-fix -- ./package-lock.json
  #   └--> Then manually replace the 3 remaining "git+..." URLs with the right version numbers
  #     > Reason [1]
  #     > This makes it so that buildNpmPackage installs the dependencies without yielding ENOTCACHED.
  postPatch = ''
    cp ${./package-lock-fixed.json} package-lock.json
  '';
```
