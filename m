From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 15:50:32 +0000
Message-ID: <563922.rc4027991147@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4027991147
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-vm-shared-directories.nix b/nixos/tests/qemu-vm-shared-directories.nix
> @@ -0,0 +1,72 @@
> [...]
> +                  f.write("after")
> +              machine.succeed("grep after /mnt/test/hello.txt")
> +
> +      with subtest("host changes are visible on reopen with cache=auto"):
> +          auto.succeed("grep before /mnt/test/hello.txt")
> +          with open("/tmp/auto/hello.txt", "w") as f:
> +              f.write("after")
> +          auto.succeed("grep after /mnt/test/hello.txt")

I don't understand how this subtest differs from the previous one. What about this is doing a "reopen"? The second `grep`? But the previous test does 2 `grep`s as well...
