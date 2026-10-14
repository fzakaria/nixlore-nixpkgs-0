From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Prefer `socat` over `telnet` for interactive PDB sessions in NixOS tests
Date: Wed, 14 Oct 2026 07:49:43 +0000
Message-ID: <566839.c6163568184@nixpkgs.nixlore.dev>
In-Reply-To: <566839@nixpkgs.nixlore.dev>
References: <566839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566839#issuecomment-6163568184
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, thanks for the input!

I verified the output with this `default.nix`:
```nix
{ nixpkgs ? import <nixpkgs> { config = {}; overlays = []; } }:
{
    test = nixpkgs.testers.runNixOSTest {
        name = "Sample test for Remote PDB notifications";
        enableDebugHook = true;

        nodes.machine = { ... }: {
        };

        testScript = ''
        print("Hello from the test!")
        machine.start()
        machine.wait_for_unit("default.target")
        machine.succeed("false")
        print("Bye from the test!")
        '';
    };
}
```
And this build command:
```bash
nix-build -A test -I "nixpkgs=/path/to/my/NixOS/nixpkgs" --builders ""
```
And the output looks like this:
```text
machine: (finished: waiting for unit default.target, in 14.45 seconds)
machine: must succeed: false
machine: output:
!!! Traceback (most recent call last):
!!!   File "<string>", line 4, in <module>
!!!     machine.succeed("false")
!!!
!!! RequestedAssertionFailed: command `false` failed (exit code 1)
!!! Breakpoint reached, run 'sudo /nix/store/nfg58hs2cn5sw90zmr3pnyvqc37k66am-attach/bin/attach 3382675'
!!! Afterward, run 'socat readline tcp:127.0.0.1:4444' to attach a debugger
RemotePdb session open at 127.0.0.1:4444, waiting for connection ...
```
What do you think?
