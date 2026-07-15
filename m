From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dbf: migrate to pyproject
Date: Wed, 15 Jul 2026 12:10:22 +0000
Message-ID: <542077.rc3587088372@nixpkgs.nixlore.dev>
In-Reply-To: <542077.patch.958b882e67d0@nixpkgs.nixlore.dev>
References: <542077@nixpkgs.nixlore.dev> <542077.patch.958b882e67d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542077#discussion_r3587088372
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix

We can replace the `checkPhase` with this:
```suggestion
  nativeCheckInputs = [ pytestCheckHook ];

  enabledTestPaths = [ "dbf/test.py" ];

  preCheck = ''
    sed -i '10itempdir = tempfile.mkdtemp()' dbf/test.py
  '';
```
