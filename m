From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] incus: 6.23.0 -> 7.0.0; incus-lts: 6.0.6-unstable-2026-03-27 -> 7.0.0
Date: Sun, 03 May 2026 12:47:34 +0000
Message-ID: <515853.rc3178131086@nixpkgs.nixlore.dev>
In-Reply-To: <515853.rc3176672328@nixpkgs.nixlore.dev>
References: <515853@nixpkgs.nixlore.dev> <515853.rc3176672328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515853#discussion_r3178131086
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/incus-tests-module.nix b/nixos/tests/incus/incus-tests-module.nix
> @@ -142,11 +142,11 @@ in
> [...]
> -                      server.set_instance_config(instance_name, "limits.cpu 1", restart=True)
> +                      server.set_instance_config(instance_name, "limits.cpu=1", restart=True)
>                        server.wait_instance_exec_success(instance_name, "nproc | grep '^1$'", timeout=90)
>  
>                    with subtest("[${image_id}] CPU limits can be hotplug changed"):
> -                      server.set_instance_config(instance_name, "limits.cpu 2")
> +                      server.set_instance_config(instance_name, "limits.cpu=2")
>                        server.wait_instance_exec_success(instance_name, "nproc | grep '^2$'", timeout=90)

I tested it on an actual machine and it seems like the hotplug operation itself works but incus fails to recognize that

https://github.com/lxc/incus/issues/3304
