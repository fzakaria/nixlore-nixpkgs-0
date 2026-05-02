From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] incus: 6.23.0 -> 7.0.0; incus-lts: 6.0.6-unstable-2026-03-27 -> 7.0.0
Date: Sat, 02 May 2026 14:18:05 +0000
Message-ID: <515853.rc3176745723@nixpkgs.nixlore.dev>
In-Reply-To: <515853.rc3176672328@nixpkgs.nixlore.dev>
References: <515853@nixpkgs.nixlore.dev> <515853.rc3176672328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515853#discussion_r3176745723
X-GitHub-Login: adamcstephens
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

This may be worth reporting upstream. If nothing else we can learn what we're doing wrong, but I wouldn't expect the upgrade to have broken this.
