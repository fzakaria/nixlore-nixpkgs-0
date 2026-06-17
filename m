From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Wed, 17 Jun 2026 16:46:26 +0000
Message-ID: <531455.c4732994597@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#issuecomment-4732994597
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is all you need with Lix or Nix.

I did that and found out I also needed `settings.use-cgroups = true` ([source](https://git.lix.systems/lix-project/lix/issues/1154)), but it still doesn't work, the container fails to start:

logs
```
vm-test-run-netbox> Machine state will be reset. To keep it, pass --keep-machine-state
vm-test-run-netbox> start all VLans
vm-test-run-netbox> (finished: start all VLans, in 0.00 seconds)
vm-test-run-netbox> ln: failed to create symbolic link '/var/run': Permission denied
vm-test-run-netbox> Traceback (most recent call last):
vm-test-run-netbox>   File "/nix/store/x5a4s058swy4b30pfq26z2q1gv69x7i7-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-netbox>     sys.exit(main())
vm-test-run-netbox>              ~~~~^^
vm-test-run-netbox>   File "/nix/store/x5a4s058swy4b30pfq26z2q1gv69x7i7-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py", line 141, in main
vm-test-run-netbox>     with Driver(
vm-test-run-netbox>          ~~~~~~^
vm-test-run-netbox>         config=load_driver_configuration(args.config),
vm-test-run-netbox>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-netbox>     ...<3 lines>...
vm-test-run-netbox>         debug=debugger,
vm-test-run-netbox>         ^^^^^^^^^^^^^^^
vm-test-run-netbox>     ) as driver:
vm-test-run-netbox>     ^
vm-test-run-netbox>   File "/nix/store/x5a4s058swy4b30pfq26z2q1gv69x7i7-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py", line 207, in __enter__
vm-test-run-netbox>     self._init_nspawn_environment()
vm-test-run-netbox>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
vm-test-run-netbox>   File "/nix/store/x5a4s058swy4b30pfq26z2q1gv69x7i7-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py", line 242, in _init_nspawn_environment
vm-test-run-netbox>     subprocess.run(["ln", "-s", "/run", "/var/run"], check=True)
vm-test-run-netbox>     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-netbox>   File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py", line 577, in run
vm-test-run-netbox>     raise CalledProcessError(retcode, process.args,
vm-test-run-netbox>                              output=stdout, stderr=stderr)
vm-test-run-netbox> subprocess.CalledProcessError: Command '['ln', '-s', '/run', '/var/run']' returned non-zero exit status 1.
error: builder for '/nix/store/v2sjhx6aaylfqy6dsczm5y31fyh05dla-vm-test-run-netbox.drv' failed with exit code 1;
```
Same issue if I switch to Nix.

> We enabled them for hydra.nixos.org and it builds these tests much more often than you do, so I would very much like to lighten its load, if acceptable to you.

That's a very good point, I'm in favor of keeping the container test, then. I'm sure the issues will be fixed in the future.
