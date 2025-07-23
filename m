From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mealie: 2.8.0 -> 3.0.2
Date: Wed, 23 Jul 2025 11:54:13 +0000
Message-ID: <427176.c3107505227@nixpkgs.nixlore.dev>
In-Reply-To: <427176@nixpkgs.nixlore.dev>
References: <427176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427176#issuecomment-3107505227
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie I need an expert nix eye on a weird bug I just encountered

When writing the test for the API, everything works great when I start with `postgres` backend for mealie, but it fails if `sqlite` is being tested first. And that's reproducible !

That makes no sense, they should be separated VMs, that shouldn't alter the state of the other ! Any pointers on this ?
(In any cases, it works now because postgres is first in the test, I just want to understand)

This works:
```python
start_all()
test_mealie(postgres)
postgres.send_monitor_command("quit")
postgres.wait_for_shutdown()
test_mealie(sqlite)
```

This doesn't:
```python
start_all()
test_mealie(sqlite)
sqlite.send_monitor_command("quit")
sqlite.wait_for_shutdown()
test_mealie(postgres)
```
