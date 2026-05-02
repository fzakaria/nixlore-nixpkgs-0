From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] incus: 6.23.0 -> 7.0.0; incus-lts: 6.0.6-unstable-2026-03-27 -> 7.0.0
Date: Sat, 02 May 2026 14:33:02 +0000
Message-ID: <515853.rc3176764802@nixpkgs.nixlore.dev>
In-Reply-To: <515853.rc3176672328@nixpkgs.nixlore.dev>
References: <515853@nixpkgs.nixlore.dev> <515853.rc3176672328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515853#discussion_r3176764802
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

It's working without the commits from this PR (with incus 6.23).

So unfortunately i do currently think this has something to do with 7.0

```
vm-test-run-incus-6.23.0-all> subtest: [virtual-machine/vm1] CPU limits can be hotplug changed
vm-test-run-incus-6.23.0-all> server: must succeed: incus config set strong-fox limits.cpu 2
vm-test-run-incus-6.23.0-all> server: (finished: must succeed: incus config set strong-fox limits.cpu 2, in 0.15 seconds)
vm-test-run-incus-6.23.0-all> server: must succeed: sleep 1
vm-test-run-incus-6.23.0-all> server: (finished: must succeed: sleep 1, in 1.03 seconds)
vm-test-run-incus-6.23.0-all> server: Waiting for successful instance exec, instance=strong-fox, project=default, command=nproc | grep '^2$'
vm-test-run-incus-6.23.0-all> server: (finished: Waiting for successful instance exec, instance=strong-fox, project=default, command=nproc | grep '^2$', in 0.17 seconds)
vm-test-run-incus-6.23.0-all> (finished: subtest: [virtual-machine/vm1] CPU limits can be hotplug changed, in 1.34 seconds)
```

Have you tried running it? Just to figure out wheter it is some fluke on my end or it's consistent accross multiple machines.
