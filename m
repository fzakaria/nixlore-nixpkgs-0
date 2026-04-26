From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openldap: bump syncrepl test sleep timeouts
Date: Sun, 26 Apr 2026 19:03:28 +0000
Message-ID: <513765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513765
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The syncrepl test scripts (test017, test019, etc.) wait a fixed `$SLEEP1`/`$SLEEP2` interval for replication to catch up and then compare provider/consumer databases once without retrying. On heavily loaded or slower (e.g. i686-linux) builders the default 7s/15s is not always enough, causing intermittent "provider and consumer databases differ" failures.

Raise `SLEEP1`/`SLEEP2` to 15s/30s, which the test suite already supports via environment variables, instead of skipping individual tests.

## Things done

- [x] Built on platform(s) - TODO
  - [ ] x86_64-linux
  - [ ] i686-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513765
base-commit: 3897d11ea5df0c64f0374d07dea581d4d36ae154
