From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.xapian: missing dist-info files
Date: Fri, 25 Jul 2025 07:22:47 +0000
Message-ID: <428201.c3116711647@nixpkgs.nixlore.dev>
In-Reply-To: <428201@nixpkgs.nixlore.dev>
References: <428201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428201#issuecomment-3116711647
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The title is correct. The problem is trying to use the xapian module that is packaged in nixos.

e.g. if I use:

```
  notmuch-sync = pkgs.python3Packages.buildPythonPackage {
    pname = "notmuch-sync";
    version = "0.0.1";
    format = "pyproject";
    src = pkgs.fetchFromGitHub {
      owner = "larskotthoff";
      repo = "notmuch-sync";
      rev = "5e9624f5cf1632658b1b5c25866f62973c297e6e";
      hash = "sha256-yvxUQ70idu8pmQjp/FmNj4A5sUL92NVF0jvAp8v44Ss=";
    };
    nativeBuildInputs = [
      pkgs.python3Packages.hatchling
    ];
    propagatedBuildInputs = [
      pkgs.python3Packages.notmuch2
      pkgs.python3Packages.xapian
    ];
    doCheck = false;
  };
```

I get the following output:

```
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built notmuch_sync-0.0.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for notmuch_sync-0.0.1-py3-none-any.whl
  - xapian-bindings not installed
```

Hence something has to be wrong with the xapian in nixos, because shouldn't it satisfy the dependency?
