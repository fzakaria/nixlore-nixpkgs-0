From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: 1.10.2 -> 1.10.3
Date: Sat, 07 Feb 2026 04:30:41 +0000
Message-ID: <487738.c3863558436@nixpkgs.nixlore.dev>
In-Reply-To: <487738@nixpkgs.nixlore.dev>
References: <487738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487738#issuecomment-3863558436
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests (`nixosTests.nebula`) did not pass on `x86_64-linux`, the particular error appears to be:

```
allowFromLighthouse # [    7.158077] nebula[791]: time="2026-02-07T04:27:30Z" level=error msg="Could not load client cert" error="unable to read pki.key file /etc/nebula/allowFromLighthouse.key: open /etc/nebula/allowFromLighthouse.key: no such file or directory"
allowFromLighthouse # [    7.167531] systemd[1]: nebula@smoke.service: Main process exited, code=exited, status=1/FAILURE
allowFromLighthouse # [    7.169875] systemd[1]: nebula@smoke.service: Failed with result 'exit-code'.
allowFromLighthouse # [    7.177135] systemd[1]: Failed to start Nebula VPN service for smoke.
```

This does not appear related to this PR though.
