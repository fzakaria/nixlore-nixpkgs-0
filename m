From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Sun, 28 Jun 2026 16:00:31 +0000
Message-ID: <530895.rc3488148307@nixpkgs.nixlore.dev>
In-Reply-To: <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3488148307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/watt.nix b/nixos/tests/watt.nix
> @@ -0,0 +1,24 @@
> [...]
> +        machine.succeed("watt --version | grep ${pkgs.watt.version}")
> +
> +    with subtest("watt exposes dbus APIs"):
> +        machine.wait_until_succeeds("busctl --system status net.hadess.PowerProfiles")
> +        machine.wait_until_succeeds("busctl --system status dev.notashelf.Watt")
> +        machine.succeed("busctl --system introspect net.hadess.PowerProfiles /net/hadess/PowerProfiles net.hadess.PowerProfiles")
> +        machine.succeed("busctl --system introspect dev.notashelf.Watt /dev/notashelf/Watt dev.notashelf.Watt")
> +        machine.succeed("busctl --system get-property dev.notashelf.Watt /dev/notashelf/Watt dev.notashelf.Watt Version | grep ${pkgs.watt.version}")

```suggestion
    machine.wait_for_unit("watt.service")
    machine.succeed("watt --version | grep ${pkgs.watt.version}")
    machine.wait_until_succeeds("busctl --system status net.hadess.PowerProfiles")
    machine.wait_until_succeeds("busctl --system status dev.notashelf.Watt")
    machine.succeed("busctl --system introspect net.hadess.PowerProfiles /net/hadess/PowerProfiles net.hadess.PowerProfiles")
    machine.succeed("busctl --system introspect dev.notashelf.Watt /dev/notashelf/Watt dev.notashelf.Watt")
    machine.succeed("busctl --system get-property dev.notashelf.Watt /dev/notashelf/Watt dev.notashelf.Watt Version | grep ${pkgs.watt.version}")
```
