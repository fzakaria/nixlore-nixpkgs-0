From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 15:59:24 +0000
Message-ID: <429553.rc2243167562@nixpkgs.nixlore.dev>
In-Reply-To: <429553.patch.ddefab083924@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.patch.ddefab083924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2243167562
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
> @@ -0,0 +1,37 @@
> [...]
> +    machine.wait_for_unit("auditd.service")
> +
> +    with subtest("Audit subsystem gets enabled"):
> +      assert "enabled 1" in machine.succeed("auditctl -s")
> +
> +    with subtest("Custom rule produces audit traces"):
> +      machine.succeed("hello")
> +      machine.succeed("ausearch -k nixos-test")

Careful: This will succeed even if the rule doesn't actually match anything. `ausearch -k` will match the addition of the rule, because the addition of the rule has the same key.

~~If you only match one syscall,~~ you can search by syscall here and only get the `hello` execution:
```suggestion
      machine.succeed("ausearch -k nixos-test -sc exit_group")
```

Edit: no need to make the rule precise actually, you can just look for the exit syscall and that'll work.
