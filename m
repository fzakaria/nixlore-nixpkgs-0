From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] incus: 6.23.0 -> 7.0.0; incus-lts: 6.0.6-unstable-2026-03-27 -> 7.0.0
Date: Sat, 02 May 2026 13:19:56 +0000
Message-ID: <515853.rc3176672328@nixpkgs.nixlore.dev>
In-Reply-To: <515853.patch.bc3c1a6907ca@nixpkgs.nixlore.dev>
References: <515853@nixpkgs.nixlore.dev> <515853.patch.bc3c1a6907ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515853#discussion_r3176672328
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

This `CPU limits can be hotplug changed` test is currently failing for me. All other tests seem to run.
```
vm-test-run-incus-7.0.0-all> subtest: [virtual-machine/vm1] CPU limits can be hotplug changed
vm-test-run-incus-7.0.0-all> server: must succeed: incus config set relative-jackal limits.cpu=2
vm-test-run-incus-7.0.0-all> server # Error: Failed updating cpu limit: Failed to allocate new core scheduling domain for vCPU threads: Failed to run: /nix/store/ypqbqlgxfhqy9z9iap1iyfn5jz3xs37c-incus-7.0.0/bin/incusd forkcoresched 0 8119 8446: exit status 1
vm-test-run-incus-7.0.0-all> server: output: 
vm-test-run-incus-7.0.0-all> !!! Test "[virtual-machine/vm1] CPU limits can be hotplug changed" failed with error: "command `incus config set relative-jackal limits.cpu=2` failed (exit code 1)"
vm-test-run-incus-7.0.0-all> !!! Traceback (most recent call last):
vm-test-run-incus-7.0.0-all> !!!   File "<string>", line 290, in <module>
vm-test-run-incus-7.0.0-all> !!!     server.set_instance_config(instance_name, "limits.cpu=2")
vm-test-run-incus-7.0.0-all> !!!   File "<string>", line 59, in set_instance_config
vm-test-run-incus-7.0.0-all> !!!     super().succeed(f"incus config set {name} {config}")
vm-test-run-incus-7.0.0-all> !!! 
vm-test-run-incus-7.0.0-all> !!! RequestedAssertionFailed: command `incus config set relative-jackal limits.cpu=2` failed (exit code 1)
vm-test-run-incus-7.0.0-all> cleanup
```
