From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Wed, 22 Jul 2026 10:30:44 +0000
Message-ID: <541354.rc3629485185@nixpkgs.nixlore.dev>
In-Reply-To: <541354.patch.00c97895aa82@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev> <541354.patch.00c97895aa82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#discussion_r3629485185
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8019,7 +8022,6 @@ with pkgs;
>  
>    qemu_test = lowPrio (
>      qemu.override {
> -      hostCpuOnly = true;
>        nixosTestRunner = true;
>      }
>    );

IIRC this was typically set to keep the bootstrap until a VM test can run rather minimal. It used to be some ~25min on my modest computer. This change would add 10% (2.5m -> 5min) due to the bigger qemu size. It also tripples the size of the qemu package.

For the purpose what you are demonstrating in the case, couldn't you set `qemu.package = qemu;` on the individual tests? Do we want to have these cross-platform tests (with software emulation) as a default? It feels rather wasteful.
