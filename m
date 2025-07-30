From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 16:18:34 +0000
Message-ID: <429553.rc2243213926@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2243167562@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2243167562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2243213926
X-GitHub-Login: nikstur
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

Actually, this doesn't seem to be the case. If I remove the hello invocation, ausearch will fail.
