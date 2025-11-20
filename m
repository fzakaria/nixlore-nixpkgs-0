From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Thu, 20 Nov 2025 22:41:00 +0000
Message-ID: <454660.rc2547925550@nixpkgs.nixlore.dev>
In-Reply-To: <454660.rc2542999063@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.rc2542999063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2547925550
X-GitHub-Login: EclStas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix

Great catch! Looks like this *always* happens with `chipsec_util` (chipsec still runs fine after that error for me, but then `chipsec_util tpm`, which should be a valid subcommand, doesn't exist). Seems as though the `*.py` files got copied over from `chipsec/library/` but the `tpm` directory wasn't copied? I don't really understand why.
I'm copying the directory over manually like you suggested: even if we build without the driver we should have the `tpm` library in there.

Was using this to test:
```nix
{
  name = "chipsec";

  nodes.machine =
    { pkgs, config, ... }:
    {
      environment.systemPackages = [
        config.boot.kernelPackages.chipsec
      ];
      boot.extraModulePackages = [ config.boot.kernelPackages.chipsec ];
      boot.kernelModules = [ "chipsec" ];
    };

  testScript = ''
    start_all()
    machine.wait_for_unit("multi-user.target")
    machine.succeed("lsmod | grep -q chipsec")
    machine.succeed("chipsec_main --help")
    machine.succeed("chipsec_util spi info")

    machine.succeed("rmmod chipsec")
    machine.fail("lsmod | grep -q chipsec")
    machine.succeed("chipsec_util spi info")
    machine.succeed("chipsec_util tpm")
  '';
}
```
