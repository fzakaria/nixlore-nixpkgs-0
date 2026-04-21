From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: fix duplicate names in type check
Date: Tue, 21 Apr 2026 06:47:40 +0000
Message-ID: <512000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512000
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr aims to fix duplicate entries of `machine` existing in `pythonizedVmNames` to avoid failing the mypy check phase.

This occurs when having a `nodes.machine` with a `networking.hostName` set to a value that is not the default `"machine"` - eg. The `nixosTest.goupile` test [is failing](https://hydra.nixos.org/build/326657238/log) on master due to this.

It is very rarely the case where the node name and the `hostName` are different. But this fix allows overriding the `networking.hostName` in nixos tests. (It was working previously but started failing recently, I have bisected the change which broke it to f1bcb61731224bd8440510fc620d3c51f3e51c85 in https://github.com/NixOS/nixpkgs/commit/f1bcb61731224bd8440510fc620d3c51f3e51c85#diff-34359c3e76b24c2a56212dd2020e937a8cccd26a5b7fc5d502ad7fda005e3632L38-R34)

With this change we no longer use `hostName` but the node's name instead for the type hints.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512000
base-commit: 7d431ae692922514eb6303befafea06f0a05e202
