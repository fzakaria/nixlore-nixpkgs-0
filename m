From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp: 2.5.2 -> 2.5.3
Date: Tue, 02 Jun 2026 19:48:55 +0000
Message-ID: <525003.r4413123369@nixpkgs.nixlore.dev>
In-Reply-To: <525003@nixpkgs.nixlore.dev>
References: <525003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525003#pullrequestreview-4413123369
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nix-build -A ppp.tests.pppd` fails:
```
vm-test-run-pppd> client # [  717.710208] systemd[1]: Starting pppd-test.service...
vm-test-run-pppd> client # [  717.747298] pppd[4659]: Warning: can't open options file /root/.ppprc: Permission denied
vm-test-run-pppd> client # [  717.749352] pppd[4659]: Warning: can't open options file /root/.ppprc: Permission denied
vm-test-run-pppd> client # [  717.751699] pppd[4659]: Can't safely use /etc/ppp/peers/test because /nix/store is group or other writable
vm-test-run-pppd> client # [  717.753764] pppd[4659]: Can't safely use /etc/ppp/peers/test because /nix/store is group or other writable
vm-test-run-pppd> client # [  717.757558] systemd[1]: pppd-test.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
vm-test-run-pppd> client # [  717.759433] systemd[1]: pppd-test.service: Failed with result 'exit-code'.
vm-test-run-pppd> client # [  717.761503] systemd[1]: Failed to start pppd-test.service.
vm-test-run-pppd> client # [  722.955630] systemd[1]: pppd-test.service: Scheduled restart job, restart counter is at 136.
...
```
