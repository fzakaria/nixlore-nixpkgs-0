From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 09:28:25 +0000
Message-ID: <454464.c3431343387@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3431343387
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your ref:

```
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  pytestCheckHook,
}:

buildPythonPackage rec {
  pname = "mat4py";
  version = "0.6.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "nephics";
    repo = "mat4py";
    tag = "v${version}";
    hash = "sha256-iG0ojfoaIZtEyHTuba1kEGazNKXQxOEGHjRc/YxJHr4=";
  };

  build-system = [ setuptools ];

  nativeCheckInputs = [ pytestCheckHook ];

  enabledTestPaths = [
    "tests.py"
  ];

  meta = {
    description = "Python module for loading and saving data in the Matlab (TM) MAT-file format";
    homepage = "https://github.com/nephics/mat4py";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ lunaticabs ];
  };
}
```

updated src and description
