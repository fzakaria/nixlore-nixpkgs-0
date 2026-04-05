From: "vherrmann" <vherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opencc: 1.2.0 -> 1.4.1
Date: Sun, 05 Apr 2026 13:37:54 +0000
Message-ID: <483939.c4188905314@nixpkgs.nixlore.dev>
In-Reply-To: <483939@nixpkgs.nixlore.dev>
References: <483939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483939#issuecomment-4188905314
X-GitHub-Login: vherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like 
```nix
{
  lib,
  buildPythonPackage,
  cmake,
  fetchFromGitHub,
  fetchPypi,
  setuptools,
  wheel,
}:

buildPythonPackage (rec {
  pname = "opencc";
  version = "1.2.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-K7kTx+04hGaybTivTIxLtBndtQMjXQcPDuGySZjvi8o=";
  };

  build-system = [ setuptools ];

  nativeBuildInputs = [
    cmake
  ];

  build-input = [
    setuptools
    wheel
  ];

  dontUseCmakeConfigure = true;

  pythonImportsCheck = [ "opencc" ];
})
```
seems to work.
