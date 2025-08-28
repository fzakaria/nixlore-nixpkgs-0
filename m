From: "amuttsch" <amuttsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_healthchecks_3.9_=E2=86=92_3.11?=
Date: Thu, 28 Aug 2025 22:13:47 +0000
Message-ID: <437520.c3235108206@nixpkgs.nixlore.dev>
In-Reply-To: <437520@nixpkgs.nixlore.dev>
References: <437520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437520#issuecomment-3235108206
X-GitHub-Login: amuttsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I figured it out. It seems like the shell prints a bit more. The output is now:

`18 objects imported automatically (use -v 2 for details).\n\nfoo\n`

Tested with the following code in the test:

```
with subtest("fooo"):
    print(repr(machine.succeed("sudo -u healthchecks echo 'print(\"foo\")' | healthchecks-manage shell")))
```

So i guess we have to update the [test](https://github.com/NixOS/nixpkgs/blob/dee033dcd58d1c5bcd79fb1b1de26217edd95512/nixos/tests/web-apps/healthchecks.nix#L37) to:

```
    with subtest("Manage script works"):
        # "shell" sucommand should succeed, needs python in PATH.
        assert "18 objects imported automatically (use -v 2 for details).\n\nfoo\n" == machine.succeed("echo 'print(\"foo\")' | sudo -u healthchecks healthchecks-manage shell")

        # Shouldn't fail if not called by healthchecks user
        assert "18 objects imported automatically (use -v 2 for details).\n\nfoo\n" == machine.succeed("echo 'print(\"foo\")' | healthchecks-manage shell")
```

The build `nix-build -A nixosTests.healthchecks` succeeds then :)
