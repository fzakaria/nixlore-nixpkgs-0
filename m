From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steve: init at 1.5.2
Date: Sun, 27 Sep 2026 15:32:47 +0000
Message-ID: <564960.rc4115919804@nixpkgs.nixlore.dev>
In-Reply-To: <564960.patch.935ffd1b42e0@nixpkgs.nixlore.dev>
References: <564960@nixpkgs.nixlore.dev> <564960.patch.935ffd1b42e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564960#discussion_r4115919804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/steve/default.nix b/nixos/tests/steve/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("systemd-modules-load.service")
> +    machine.succeed("test -c /dev/cuse")
> +    print(
> +        machine.succeed(
> +            "STEVE=${steve}/bin/steve ${python}/bin/python -B -m pytest -v -p no:cacheprovider ${testSource}/test",

```suggestion
            "STEVE=${lib.getExe steve} ${lib.getExe python} -B -m pytest -v -p no:cacheprovider ${testSource}/test",
```
