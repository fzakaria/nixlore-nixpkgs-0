From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.16 -> 2.4.17
Date: Sat, 18 Apr 2026 16:13:08 +0000
Message-ID: <510936.c4274079545@nixpkgs.nixlore.dev>
In-Reply-To: <510936@nixpkgs.nixlore.dev>
References: <510936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510936#issuecomment-4274079545
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a bit and it seems printing works (with my printers), but VM tests fail (as reported by @r-ryantm) with
```
vm-test-run-printing> server # [   19.217898] cupsd[1209]: REQUEST [v1.2001:db8:1::1] - - "POST /printers/DeskjetLocal HTTP/1.1" 200 229 Validate-Job successful-ok
vm-test-run-printing> server # [   19.220095] cupsd[1209]: [Job 1] Adding start banner page "none".
vm-test-run-printing> server # [   19.220983] cupsd[1209]: [Job 1] Queued on "DeskjetLocal" by "remroot".
vm-test-run-printing> server # [   19.222319] cupsd[1209]: REQUEST [v1.2001:db8:1::1] - - "POST /printers/DeskjetLocal HTTP/1.1" 200 182 Create-Job successful-ok
vm-test-run-printing> server # [   19.377567] cupsd[1209]: segfault at 0 ip 00005654e25c8e50 sp 00007ffd8ddb2d90 error 4 in cupsd[fe50,5654e25c4000+43000] likely on CPU 0 (core 0, socket 0)
vm-test-run-printing> server # [   19.379014] Code: 85 ff 49 89 c5 41 0f 95 c7 4d 85 ed 0f 84 8c 00 00 00 48 8d 35 ca e8 03 00 4c 89 ef e8 69 b4 ff ff 85 c0 75 1c 45 84 ff 74 17 <49> 8b 3e 48 8d b5 c8 fe ff ff e8 99 cb ff ff 85 c0 0f 84 97 fe ff
vm-test-run-printing> server # [   19.237203] systemd-coredump[1305]: Process 1209 (cupsd) of user 0 terminated abnormally with signal 11/SEGV, processing...
```
