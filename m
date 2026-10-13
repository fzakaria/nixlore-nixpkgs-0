From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Tue, 13 Oct 2026 12:21:44 +0000
Message-ID: <570621.rc4258542077@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4258331752@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4258331752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4258542077
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix

We are performing the extra step (transparent `disabled` -> `meta.problems.unsupportedPython` transformation) when `buildPythonPackage`/`buildPythonApplication` take the argument, but not when `overridePythonAttrs` takes the `newArgs`.
