From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Wed, 05 Nov 2025 06:05:43 +0000
Message-ID: <449939.c3489513922@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3489513922
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if related. I'm on `6.18.0-rc3` / `nixpkgs-unstable` with luks full disk encryption and `systemd-bootd`. Last generation to boot was build 2025-10-21 (with kernel `6.18.0-rc2`).

Later generations seemingly hanged at the point where I expected a prompt for the luks passphrase, so ctrl-alt-del to the 2025-10-21-generation. But some days ago I powered on my laptop, got distracted, and got back to a passphrase prompt. It turns out the boot process gets delayed for 90 seconds as it is waiting for `/dev/tpm0`/ and `/dev/tpmrm0`.

`journalctl -b -g tpm`:
```
[..]
Dec 19 22:27:50 gekko systemd[1]: Expecting device /dev/tpm0...
Dec 19 22:27:50 gekko systemd[1]: Expecting device /dev/tpmrm0...
Nov 05 06:36:54 gekko systemd[1]: dev-tpm0.device: Job dev-tpm0.device/start timed out.
Nov 05 06:36:54 gekko systemd[1]: Timed out waiting for device /dev/tpm0.
Nov 05 06:36:54 gekko systemd[1]: dev-tpm0.device: Job dev-tpm0.device/start failed with result 'timeout'.
Nov 05 06:36:54 gekko systemd[1]: dev-tpmrm0.device: Job dev-tpmrm0.device/start timed out.
Nov 05 06:36:54 gekko systemd[1]: Timed out waiting for device /dev/tpmrm0.
Nov 05 06:36:54 gekko systemd[1]: dev-tpmrm0.device: Job dev-tpmrm0.device/start failed with result 'timeout'.
[..]
```

Does NixOS boot for you if you give it some time?
