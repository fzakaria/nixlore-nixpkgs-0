From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Thu, 27 Aug 2026 14:38:26 +0000
Message-ID: <550650.c5440727460@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#issuecomment-5440727460
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj @scottstephens @numinit guys, thanks!

I updated the PR:
1. Changed hardcoded `/etc/tpmrm0` to `config.security.tpm2.tctiEnvironment.deviceConf`.
    I did not find a way for `systemd` service to allowlist all tpm devices. Hopefully using `deviceConf` is more precise here. 
3. Updated hardening doc in `wireless.section.md`.
4. Added wifi E2E test (not without AI help). It has one quirk though. In order for it to fully work it needs latest `libp11` with fix for this issue: https://github.com/OpenSC/libp11/issues/672
    Since it is not yet in a release version of `libp11` I only set that patch for the test. Once new `libp11` is released, it could be updated in `nixpkgs` and that W/A could be removed.
