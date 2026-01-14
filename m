From: "ryoppippi" <ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-language-server: init at 0.0.3
Date: Wed, 14 Jan 2026 10:30:17 +0000
Message-ID: <479030.c3748859691@nixpkgs.nixlore.dev>
In-Reply-To: <479030@nixpkgs.nixlore.dev>
References: <479030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479030#issuecomment-3748859691
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub repo ([actions/languageservices](https://github.com/actions/languageservices)) is a monorepo managed by Lerna containing multiple packages. I tried building from it using `stdenv.mkDerivation` with `fetchNpmDeps`, but ran into issues:

1. The lockfile in the repo is out of sync with the package.json (`npm ci` fails with "Missing: encoding@ from lock file")
2. Building requires handling npm workspaces (`--workspace=languageserver`)
3. The npm version on the registry (0.0.3) differs from the repo version (0.3.35)

The npm tarball is the actual published package but doesn't include a lockfile, so we need to provide one for `buildNpmPackage`.

If there's a preferred pattern in nixpkgs for handling monorepo npm packages, I'm happy to switch to that approach.
