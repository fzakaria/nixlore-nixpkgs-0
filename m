From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Wed, 12 Aug 2026 16:55:37 +0000
Message-ID: <551178.c5269830142@nixpkgs.nixlore.dev>
In-Reply-To: <551178@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#issuecomment-5269830142
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see how this test case guards against regressions in the prescribed use-case.

The regression happened when the injection of the external `pkgs` is conditional on `config.nixpkgs.config` (which cause infinite recursion, most likely due to https://github.com/NixOS/nixpkgs/pull/523622/changes#diff-d8c48bdf5db8c63b4221f4f9664402a20b5abf38a0ff57b10faea3a7a80ef1ffR146). My use case is that if `nixpkgs.config` is not empty I don't want to inject the external `pkgs` (which would silently ignore `config.nixpkgs.config`). 

which is why in my test `pkgs` is set conditionally on `config.nixpkgs.config` (which would trigger the infinite recursion I had with #523622)
