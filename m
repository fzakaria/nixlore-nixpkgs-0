From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Mon, 05 Oct 2026 08:00:45 +0000
Message-ID: <569853.rc4181835538@nixpkgs.nixlore.dev>
In-Reply-To: <569853.patch.7d634a56d8db@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev> <569853.patch.7d634a56d8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#discussion_r4181835538
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-nsresourced-mountfsd.nix b/nixos/tests/systemd-nsresourced-mountfsd.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +
> +    with subtest("BPF LSM is active"):
> +        lsm = machine.succeed("cat /sys/kernel/security/lsm")
> +        assert "bpf" in lsm, f"BPF LSM is not active: {lsm}"

(nit, feel free to disregard) `t.assertIn("bpf",lsm)` gives you useful error messages for free in here.
