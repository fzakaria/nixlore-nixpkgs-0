From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: mark broken on darwin
Date: Mon, 03 Nov 2025 19:39:08 +0000
Message-ID: <458207.c3482193161@nixpkgs.nixlore.dev>
In-Reply-To: <458207@nixpkgs.nixlore.dev>
References: <458207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458207#issuecomment-3482193161
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this is an upstream issue and not nix sandbox.

e.g. here's the error in a non-sandbox build:

```
┃        > --- FAIL: TestMergeJobOptions (0.00s)
┃        >     --- FAIL: TestMergeJobOptions/Ignore (0.00s)
┃        >         docker_run_test.go:383:
┃        >              Error Trace:    /nix/var/nix/builds/nix-29399-2550397556/source/act/container/docker_run_test.go:383
┃        >              Error:          Received unexpected error:
┃        >                              Cannot process container options: '--pid=host --device=/dev/sda': 'unknown server OS: darwin'
┃        >              Test:           TestMergeJobOptions/Ignore
┃        > time="2025-11-03T19:37:42Z" level=debug msg="Stripping prefix:/nix/var/nix/builds/nix-29399-2550397556/TestCopyDir1124336554/001/ src:/nix/var/nix/builds/nix-29399-2550397556/…
┃        > FAIL
┃        > FAIL code.forgejo.org/forgejo/runner/v11/act/container       0.334s
┃        > FAIL
┃        For full logs, run:
┃          nix log /nix/store/myqv8p1j557h56nk91zpkxm8m707zv8j-forgejo-runner-11.2.0.drv
```
