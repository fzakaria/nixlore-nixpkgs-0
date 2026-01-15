From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.12.0 -> 24.13.0
Date: Thu, 15 Jan 2026 13:39:26 +0000
Message-ID: <479699.c3754901218@nixpkgs.nixlore.dev>
In-Reply-To: <479699@nixpkgs.nixlore.dev>
References: <479699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479699#issuecomment-3754901218
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I can't reproduce:

```console
$ nix-build -A pkgs.nodejs_24.passthru.tests
/nix/store/lb15mng5bl8flcwm54nssbxdrl0rbldm-nodejs-24.13.0-test-version
$ git rev-parse HEAD                                       
4cf78ae2a16c1ac23f2a114526de1f9828a4f40f
$ nix --extra-experimental-features nix-command eval --impure --raw --expr '(import ./. {}).stdenv.hostPlatform.system'
aarch64-darwin
```
