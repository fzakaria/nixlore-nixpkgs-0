From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 14 May 2026 19:27:45 +0000
Message-ID: <496325.c4454047323@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#issuecomment-4454047323
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a problem with escaping dashes in the service name.

Creating a `test` instance works well:

```console
$ systemctl list-units | grep forgejo-runner
  forgejo-runner@test.service             loaded active running   Forgejo Actions Runner (test)
  system-forgejo\x2drunner.slice          loaded active active    Slice /system/forgejo-runner
```

But creating `test-test` instance makes the service fail:
```console
$ systemctl list-units | grep forgejo-runner
● forgejo-runner@test\x2dtest.service     loaded activating auto-restart Forgejo Actions Runner (test-test)
  system-forgejo\x2drunner.slice          loaded active     active       Slice /system/forgejo-runner
$ systemctl status forgejo-runner@test\x2dtest.service     
○ forgejo-runner@testx2dtest.service - Forgejo Actions Runner (testx2dtest)
     Loaded: bad-setting (Reason: Unit forgejo-runner@testx2dtest.service has a bad unit file setting.)
     Active: inactive (dead)

May 14 21:24:49 geptop-xmg systemd[1]: forgejo-runner@testx2dtest.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.

```
