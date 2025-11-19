From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Wed, 19 Nov 2025 21:34:13 +0000
Message-ID: <454660.rc2543638224@nixpkgs.nixlore.dev>
In-Reply-To: <454660.rc2542999063@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.rc2542999063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2543638224
X-GitHub-Login: EclStas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix

Ah I think I see what's going on! `pkgs.chipsec` always builds with the option `withDriver = false`.
If I do this things seem to work well:

```nix
{
  name = "chipsec";

  nodes.machine =
    { pkgs, config, ... }:
    {
      environment.systemPackages = [
        config.boot.kernelPackages.chipsec
      ];
    };

  testScript = ''
    start_all()
    machine.wait_for_unit("multi-user.target")
    machine.succeed("chipsec_main --help")
    machine.succeed("chipsec_util spi info")
  '';
}
```
I added `spi info` to the test since that one certainly requires the kernel driver.
