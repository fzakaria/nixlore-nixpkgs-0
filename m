From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraform-backend: init module
Date: Sun, 20 Sep 2026 19:28:55 +0000
Message-ID: <554986.rc4057854902@nixpkgs.nixlore.dev>
In-Reply-To: <554986.rc4053768949@nixpkgs.nixlore.dev>
References: <554986@nixpkgs.nixlore.dev> <554986.rc4053768949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986#discussion_r4057854902
X-GitHub-Login: KiaraGrouwstra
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

Agreed, removed. The key now comes from `/dev/urandom` at run time, so there is no store file to check. The OpenTofu round-trip already fails if the decoder rejects the key.
