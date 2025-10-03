From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] systemd: v257.9 -> v258
Date: Fri, 03 Oct 2025 13:20:52 +0000
Message-ID: <427968.c3365664824@nixpkgs.nixlore.dev>
In-Reply-To: <427968@nixpkgs.nixlore.dev>
References: <427968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427968#issuecomment-3365664824
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`journal-gatewayd` fails to start up. Seems that the `--trust` flag is not supported when not linking with `gnutls`

https://github.com/systemd/systemd/blob/main/src/journal-remote/journal-gatewayd.c#L1197-L1200


```
vm-test-run-systemd-journal-gateway> client # [   17.549901] systemd[1]: Started Journal Gateway Service.
vm-test-run-systemd-journal-gateway> client # [   17.649900] systemd-journal-gatewayd[994]: Option --trust= is not available.
vm-test-run-systemd-journal-gateway> client # [   17.655780] systemd[1]: systemd-journal-gatewayd.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-systemd-journal-gateway> client # [   17.658722] systemd[1]: systemd-journal-gatewayd.service: Failed with result 'exit-code'.
vm-test-run-systemd-journal-gateway> client # [   17.661488] systemd[1]: systemd-journal-gatewayd.service: Start request repeated too quickly.
vm-test-run-systemd-journal-gateway> client # [   17.662462] systemd[1]: systemd-journal-gatewayd.service: Failed with result 'exit-code'.
vm-test-run-systemd-journal-gateway> client #   0     0    0     0    0  [   17.664753] systemd[1]: Failed to start Journal Gateway Service.
vm-test-run-systemd-journal-gateway> client # [   17.665378] systemd[1]: systemd-journal-gatewayd.socket: Failed with result 'service-start-limit-hit'.

```


I think this has to do with the removal of `gnutls` ?

I'm fine with dropping the option from the module
