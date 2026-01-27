From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_transmission=5F4:_4.0.6_=E2=86=92_4.1.0?=
Date: Tue, 27 Jan 2026 06:12:51 +0000
Message-ID: <457906.c3803306165@nixpkgs.nixlore.dev>
In-Reply-To: <457906@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906#issuecomment-3803306165
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transmission has been updated to version 4.1.0 on the 4.1.x branch
https://github.com/transmission/transmission/tree/4.1.x

I test following nix file, and it can run in headless mode as a daemon
```
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  curl,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "transmission";
  version = "4.1.0";

  src = fetchFromGitHub {
    owner = "transmission";
    repo = "transmission";
    fetchSubmodules = true;
    rev = "272401184f0736e6063f9da90be7d037e907508a";
    hash = "sha256-glmwa06+jCyL9G2Rc58Yrvzo+/6Qu3bqwqy02RWgG64=";
  };

  nativeBuildInputs = [
    cmake
  ];

  buildInputs = [
    curl
  ];
})

```
Could we just use the third-party libraries in submodules?
