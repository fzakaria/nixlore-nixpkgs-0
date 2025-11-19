From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Wed, 19 Nov 2025 17:44:29 +0000
Message-ID: <454660.rc2542999063@nixpkgs.nixlore.dev>
In-Reply-To: <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2542999063
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix

Everything looks good, but we lack one small step to actually make the module loadable:

```suggestion

  postInstall = lib.optionalString withDriver ''
    pushd $out/${python3.pkgs.python.sitePackages}/chipsec/helper/linux
      xz chipsec.ko
      install -D chipsec.ko.xz $out/lib/modules/${kernel.modDirVersion}/chipsec.ko.xz
    popd
  '';
  
```

To check, I wrote a small NixOS test that does so:

```nix
{
  name = "chipsec";

  nodes.machine =
    { pkgs, config, ... }:
    {
      environment.systemPackages = [
        pkgs.chipsec
      ];

      boot.extraModulePackages = [ config.boot.kernelPackages.chipsec ];
      boot.kernelModules = [ "chipsec" ];
    };

  testScript = ''
    start_all()

    machine.wait_for_unit("multi-user.target")
    machine.succeed("lsmod | grep -q chipsec")
    machine.succeed("chipsec_main --help")
  '';
}
```

If you want to try it, copy the code block, above, to `nixos/tests/chipsec.nix`, then add the following line in `nixos/tests/all-tests.nix` (preferably preserving the alphabetical order):

```nix
  chipsec = runTestOn [ "x86_64-linux" ] ./chipsec.nix;
```

Then run:

```shellSession
nix-build -A nixosTests.chipsec
```
