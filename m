From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 2.1.0 -> 2.1.1
Date: Sat, 04 Jul 2026 17:23:15 +0000
Message-ID: <538375.c4883214237@nixpkgs.nixlore.dev>
In-Reply-To: <538375@nixpkgs.nixlore.dev>
References: <538375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538375#issuecomment-4883214237
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-build -A syncthing.tests` fails with this error:
```bash 
!!! Traceback (most recent call last):
!!!   File "<string>", line 1, in <module>
!!!     a.succeed("systemctl list-unit-files | awk '$1 == \"syncthing-init.service\" {exit 1;}'")
!!! 
!!! RequestedAssertionFailed: command `systemctl list-unit-files | awk '$1 == "syncthing-init.service" {exit 1;}'` failed (exit code 1)
```
Running the same command on master (AKA 2.1.0) successfully completes.

Failing test is in `nixos/tests/syncthing/no-settings.nix.` It wants to ensure that `syncthing-init.service` does not exist.

I'm not sure what to make of the error but i built and tested the binary. Ran `nixpkgs review` independently with a clean build.

Changes look good, title of commit looks good, the two errors are odd. Input from other committers are appreciated.
