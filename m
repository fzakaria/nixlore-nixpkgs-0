From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add option to force kvm use
Date: Wed, 15 Apr 2026 11:05:38 +0000
Message-ID: <509553.rc3085950071@nixpkgs.nixlore.dev>
In-Reply-To: <509553.patch.5f5734db9d73@nixpkgs.nixlore.dev>
References: <509553@nixpkgs.nixlore.dev> <509553.patch.5f5734db9d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509553#discussion_r3085950071
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -210,6 +212,7 @@ def run(
>              ),
>              stdin=subprocess.PIPE,
>              stdout=subprocess.PIPE,
> +            stderr=subprocess.STDOUT,

@tfc We are now piping the QEMU stderr to its stdout so that any error messages it prints are included in the output from `accept_or_fail`.
