From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mealie: investigate test order leading to failure
Date: Fri, 01 Aug 2025 12:54:16 +0000
Message-ID: <430109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430109
X-GitHub-Login: ambroisie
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

_Originally posted by @litchipi in https://github.com/NixOS/nixpkgs/issues/427176#issuecomment-3107505227_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430109
