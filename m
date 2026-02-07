From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch buildPythonApplication packages to use finalAttrs
Date: Sat, 07 Feb 2026 05:25:43 +0000
Message-ID: <487735.r3766321800@nixpkgs.nixlore.dev>
In-Reply-To: <487735@nixpkgs.nixlore.dev>
References: <487735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487735#pullrequestreview-3766321800
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`netbox.pythonPath` fails to evaluate, probably a few other attrs that aren't part of the derivation's eval as well.
```
error: attribute 'dependencies' missing
       at <nixpkgs>/pkgs/by-name/ne/netbox_4_4/package.nix:111:41:
          110|     # PYTHONPATH of all dependencies used by the package
          111|     pythonPath = py.pkgs.makePythonPath finalAttrs.dependencies;
             |                                         ^
          112|     inherit (py.pkgs) gunicorn;

```
A similar thing happened in https://github.com/NixOS/nixpkgs/pull/480960, so perhaps this should be held off until these issues with the Python `finalAttrs` builder are resolved.
