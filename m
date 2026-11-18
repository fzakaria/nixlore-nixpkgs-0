From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Wed, 18 Nov 2026 22:55:13 +0000
Message-ID: <551532.rc4621989214@nixpkgs.nixlore.dev>
In-Reply-To: <551532.rc4621865991@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev> <551532.rc4621865991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#discussion_r4621989214
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix

Upstream’s `setup.py` includes `platform.abi3.so` as package data and expects it to already exist when setuptools builds the wheel. It doesn’t invoke Cargo. We run `cargo build` in `preBuild` to compile the extension and copy it into `proton/vpn/` before the wheel is built. The same Cargo invocation also builds `nm-protun-service` and `proton-vpn-kill-switch-service`, which we install separately.
