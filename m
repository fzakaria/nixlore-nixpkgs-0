From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald-{gateway,remote}: remove TLS support
Date: Thu, 25 Jun 2026 13:09:56 +0000
Message-ID: <535263.c4799598290@nixpkgs.nixlore.dev>
In-Reply-To: <535263@nixpkgs.nixlore.dev>
References: <535263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535263#issuecomment-4799598290
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test still fails for me:

```
vm-test-run-systemd-journal-upload> client # [   14.600929] systemd-journal-upload[1322]: Buffer space is too small to write entry.
vm-test-run-systemd-journal-upload> client # [   14.604448] systemd-journal-upload[1322]: Upload to https://server:443/upload failed: operation abortedk
vm-test-run-systemd-journal-upload> client # [   14.617223] systemd[1]: systemd-journal-upload.service: Main process exited, code=exited, status=1/FAILE
vm-test-run-systemd-journal-upload> client # [   14.619670] systemd[1]: systemd-journal-upload.service: Failed with result 'exit-code'.
vm-test-run-systemd-journal-upload> client # [   14.623234] systemd[1]: systemd-journal-upload.service: Consumed 47ms CPU time over 151ms wall clock ti.
vm-test-run-systemd-journal-upload> client # [   17.724571] systemd[1]: systemd-journal-upload.service: Scheduled restart job, restart counter is at 1.
vm-test-run-systemd-journal-upload> client # [   17.734949] systemd[1]: Starting Journal Remote Upload Service...
vm-test-run-systemd-journal-upload> client # [   17.782209] systemd[1]: Started Journal Remote Upload Service.
vm-test-run-systemd-journal-upload> client # [   17.814312] systemd-journal-upload[1345]: Buffer space is too small to write entry.
vm-test-run-systemd-journal-upload> client # [   17.817558] systemd-journal-upload[1345]: Upload to https://server:443/upload failed: operation abortedk
vm-test-run-systemd-journal-upload> client # [   17.825316] systemd[1]: systemd-journal-upload.service: Main process exited, code=exited, status=1/FAILE
vm-test-run-systemd-journal-upload> client # [   17.827904] systemd[1]: systemd-journal-upload.service: Failed with result 'exit-code'.
vm-test-run-systemd-journal-upload> client # [   17.831120] systemd[1]: systemd-journal-upload.service: Consumed 38ms CPU time over 3.200s wall clock t.
vm-test-run-systemd-journal-upload> client # [   22.124645] systemd[1]: systemd-journal-upload.service: Scheduled restart job, restart counter is at 2.
vm-test-run-systemd-journal-upload> client # [   22.130509] systemd[1]: Starting Journal Remote Upload Service...
vm-test-run-systemd-journal-upload> client # [   22.172347] systemd[1]: Started Journal Remote Upload Service.
vm-test-run-systemd-journal-upload> client # [   22.200888] systemd-journal-upload[1369]: Buffer space is too small to write entry.
vm-test-run-systemd-journal-upload> client # [   22.203739] systemd-journal-upload[1369]: Upload to https://server:443/upload failed: operation aborted by callback
vm-test-run-systemd-journal-upload> client # [   22.209795] systemd[1]: systemd-journal-upload.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-systemd-journal-upload> client # [   22.212399] systemd[1]: systemd-journal-upload.service: Failed with result 'exit-code'.
```
