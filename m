From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: avoid deprecated override of pybind11
Date: Tue, 13 Jan 2026 23:23:08 +0000
Message-ID: <479764.r3658273865@nixpkgs.nixlore.dev>
In-Reply-To: <479764@nixpkgs.nixlore.dev>
References: <479764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479764#pullrequestreview-3658273865
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> is this the best solution?

Assuming stdenv actually needs overriding, as per the existing code, then yes: this is essentially the only way to build `pybind11` with a different stdenv.

Under the hood, the deprecation/compatibility layer does the same thing; overriding `buildPythonPackage` with the supplied stdenv:
https://github.com/NixOS/nixpkgs/blob/63f6f2e6e3441b2558403d817c63e8a077b4e21f/pkgs/development/interpreters/python/python-packages-base.nix#L62

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
