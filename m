From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test driver doctests
Date: Mon, 02 Nov 2026 15:46:21 +0000
Message-ID: <581841.rc4444440858@nixpkgs.nixlore.dev>
In-Reply-To: <581841.rc4437358590@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev> <581841.rc4437358590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841#discussion_r4444440858
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -179,6 +179,32 @@ def make_command(args: list) -> str:
> [...]
> +    >>> parse_systemctl_property("") is None
> +    True
> +    >>> parse_systemctl_property("no property") is None
> +    True
> +    """
> +    match = re.match(r"^([^=]+)=(.*)$", line)
> +    if match is None:
> +        return None

```nix
let
  pkgs = import ./. { };
in
pkgs.testers.runNixOSTest {
  name = "execstart-multiline";

  nodes.machine = {
    systemd.services.multiline.serviceConfig.ExecStart = ''/bin/sh -c "echo a\necho b"'';
  };

  testScript = ''
    print(machine.succeed("systemctl show multiline.service --property=ExecStart"))
    print({k: v for k, v in machine.get_unit_info("multiline.service").items() if k.startswith(("Exec", "echo"))})
    print(machine.get_unit_property("multiline.service", "ExecStart"))
  '';
}
```

this test fires our assertion and i get output like this:

```shell
[9.88s] machine: (finished: must succeed: systemctl show multiline.service --property=ExecStart, in 9.87 seconds)
ExecStart={ path=/bin/sh ; argv[]=/bin/sh -c echo a
echo b ; ignore_errors=no ; start_time=[n/a] ; stop_time=[n/a] ; pid=0 ; code=(null) ; status=0/0 }
```

```shell
    assert parsed is not None, invalid_output_message
           ^^^^^^^^^^^^^^^^^^
AssertionError: systemctl show --property "ExecStart" "multiline.service"produced invalid output: ExecStart={ path=/bin/sh ; argv[]=/bin/sh -c echo a
echo b ; ignore_errors=no ; start_time=[n/a] ; stop_time=[n/a] ; pid=0 ; code=(null) ; status=0/0 }
```
