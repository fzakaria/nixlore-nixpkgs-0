From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix listenOnPort option
Date: Sun, 22 Feb 2026 11:10:08 +0000
Message-ID: <455222.rc2837612321@nixpkgs.nixlore.dev>
In-Reply-To: <455222.patch.fa252e8eb5ad@nixpkgs.nixlore.dev>
References: <455222@nixpkgs.nixlore.dev> <455222.patch.fa252e8eb5ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455222#discussion_r2837612321
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
> @@ -1,30 +1,57 @@
> [...]
> -    machine.succeed("host 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
> +    with subtest("Bind starts and responds"):
> +      machine.wait_for_unit("bind.service")
> +      machine.succeed("host 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
> +
> +    with subtest("Bind start and responds none default port"):
> +      machineNoneDefaultPort.wait_for_unit("bind.service")
> +      machineNoneDefaultPort.succeed("host -p 9053 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")

```suggestion
    with subtest("Bind starts and responds on nondefault port"):
      machineNonDefaultPort.wait_for_unit("bind.service")
      machineNonDefaultPort.succeed("host -p 9053 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
```
