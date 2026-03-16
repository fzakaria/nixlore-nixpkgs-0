From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpftrace: 0.24.2 -> 0.25.0
Date: Mon, 16 Mar 2026 06:57:46 +0000
Message-ID: <500268.rc2938501992@nixpkgs.nixlore.dev>
In-Reply-To: <500268.patch.77d48e8943ad@nixpkgs.nixlore.dev>
References: <500268@nixpkgs.nixlore.dev> <500268.patch.77d48e8943ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500268#discussion_r2938501992
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
> @@ -34,12 +34,12 @@
>          "    printf(\"tgid: %d\\n\", ((struct task_struct*) curtask)->tgid); exit() "
>          "}'"))
>      # module BTF (bpftrace >= 0.17)
> -    # test is currently disabled on aarch64 as kfunc does not work there yet

by the way I had removed the aarch64 check in https://github.com/NixOS/nixpkgs/pull/446368

That commit is no longer needed with your update but if you don't mind pulling in the other commit about ulimit it'd be appreciated (so I can drop that PR...), and use fentry instead of kfunc of the test below.
