From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Sat, 03 Jan 2026 12:57:44 +0000
Message-ID: <476401.rc2658910581@nixpkgs.nixlore.dev>
In-Reply-To: <476401.rc2658893958@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev> <476401.rc2658893958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#discussion_r2658910581
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix

Update:

~Nah. `webmacs` is a Python application called with `pkgs.callPackage`, while `psutil` is a Pythin package called with `python3Packages.callPackage`.~

The previous `inherit stdenv` (added in PR #266754) comes with special `callPackage` arguments specified in `python-packages.nix`, and the latter is no longer there.

Update:

The `webmacs`'s `stdenv` is also specified via its `callPackage` arguments in `all-packages.nix`.
