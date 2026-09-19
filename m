From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraform-backend: init module
Date: Sat, 19 Sep 2026 16:15:07 +0000
Message-ID: <554986.rc4053768949@nixpkgs.nixlore.dev>
In-Reply-To: <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
References: <554986@nixpkgs.nixlore.dev> <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986#discussion_r4053768949
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/terraform-backend.nix b/nixos/tests/terraform-backend.nix
> @@ -0,0 +1,111 @@
> [...]
> +    import shlex
> +
> +    machine.wait_for_unit("terraform-backend.service")
> +    machine.wait_for_open_port(8080)
> +    machine.wait_for_open_port(8081)
> +
> +    with subtest("the key file survives the store unmodified"):
> +        machine.succeed("test $(wc -c < ${kmsKey}) -eq 44")

This seems a bit paranoid.
