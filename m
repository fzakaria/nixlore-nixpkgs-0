From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libcec: fix pythonSupport
Date: Tue, 13 Oct 2026 02:43:15 +0000
Message-ID: <573303.c6137041531@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303#issuecomment-6137041531
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test this PR and looks like `pycec` still doesn't see the `libcec` python bindings. In the `pycec` derivation under `nix-support/propagated-build-inputs` file there is `/nix/store/l6sv9l7s2fmk68dc2f6dx2yllybjxfc8-libcec-8.1.7-dev` which suggests that it's built against the `dev` output of `libcec` which doesn't have needed bindings. I have no idea why instead of using `out` it's using `dev`.
