From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 14 May 2026 19:37:16 +0000
Message-ID: <496325.c4454111301@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#issuecomment-4454111301
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears your shell may have removed the backslash here?

You're right, here are the correct error logs:
```console
$ systemctl status 'forgejo-runner@test\x2dtest.service'
● forgejo-runner@test\x2dtest.service - Forgejo Actions Runner (test-test)
     Loaded: loaded (/etc/systemd/system/forgejo-runner@.service; enabled; preset: ignored)
    Drop-In: /nix/store/92p4ad7mrdgms6zfkkmaqxzhp5jl1nc1-system-units/forgejo-runner@test\x2dtest.service.d
             └─overrides.conf
     Active: activating (auto-restart) (Result: resources) since Thu 2026-05-14 21:35:06 CEST; 1s ago
 Invocation: ad28e3541489454398b200c28e54d792
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 0B
        CPU: 0
$ journalctl -eu 'forgejo-runner@test\x2dtest.service' | tail
May 14 21:35:30 geptop-xmg systemd[1]: forgejo-runner@test\x2dtest.service: Failed with result 'resources'.
May 14 21:35:30 geptop-xmg systemd[1]: Failed to start Forgejo Actions Runner (test-test).
May 14 21:35:32 geptop-xmg systemd[1]: forgejo-runner@test\x2dtest.service: Scheduled restart job, restart counter is at 321.
May 14 21:35:32 geptop-xmg systemd[1]: forgejo-runner@test\x2dtest.service: Failed to spawn 'start' task: Invalid argument
May 14 21:35:32 geptop-xmg systemd[1]: forgejo-runner@test\x2dtest.service: Failed with result 'resources'.
May 14 21:35:32 geptop-xmg systemd[1]: Failed to start Forgejo Actions Runner (test-test).
May 14 21:35:34 geptop-xmg systemd[1]: forgejo-runner@test\x2dtest.service: Scheduled restart job, restart counter is at 322.
May 14 21:35:34 geptop-xmg systemd[1]: forgejo-runner@test\x2dtest.service: Failed to spawn 'start' task: Invalid argument
May 14 21:35:34 geptop-xmg systemd[1]: forgejo-runner@test\x2dtest.service: Failed with result 'resources'.
May 14 21:35:34 geptop-xmg systemd[1]: Failed to start Forgejo Actions Runner (test-test).
```

(I was expecting a "Unit X.service could not be found." error if the service name doesn't exist, but turns out `@` services behave differently)
