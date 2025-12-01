From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild: remove
Date: Mon, 01 Dec 2025 19:43:13 +0000
Message-ID: <466809.rc2578381124@nixpkgs.nixlore.dev>
In-Reply-To: <466809.patch.283a928da113@nixpkgs.nixlore.dev>
References: <466809@nixpkgs.nixlore.dev> <466809.patch.283a928da113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466809#discussion_r2578381124
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -181,12 +164,6 @@
>          target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
>          assert target_hostname == "config-2-deployed", f"{target_hostname=}"
>  
> -      with subtest("Deploy to bob@target with password based sudo"):
> -        # TODO: investigate why --ask-sudo-password from nixos-rebuild-ng is not working here
> -        deployer.succeed(r'${lib.optionalString withNg "NIX_SSHOPTS=-t "}passh -c 3 -C -p ${nodes.target.users.users.bob.password} -P "\[sudo\] password" nixos-rebuild switch -I nixos-config=/root/configuration-3.nix --target-host bob@target --sudo &>/dev/console')
> -        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
> -        assert target_hostname == "config-3-deployed", f"{target_hostname=}"

Deleting this test since it is difficult to test this using `nixos-rebuild-ng` and `--ask-sudo-password` because `getpass.getpass` (the way we ask the `sudo` password with `--ask-sudo-password`) doesn't use the stdin, instead opening the tty directly.

We could make this test work by passing `getpass.getpass(..., stream=sys.stdin)`, but not sure if it makes sense to change the code just to make a test pass. Also, `getpass.getpass` should be a pretty standard interface in Python and unlikely to break, and the rest of the code for `--ask-sudo-password` is pretty well tested against regressions. So I think removing this test should be fine.
