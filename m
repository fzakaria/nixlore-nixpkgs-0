From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Tue, 03 Nov 2026 07:25:19 +0000
Message-ID: <582268.c6597888192@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#issuecomment-6597888192
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but indeed just having `wantedBy = [ "cryptsetup.target" ];` seems to be enough. At least it causes the test to pass

Oh. The issue is just that nothing was pulling the socket in. Then yea this is still the wrong fix. The `WantedBy` in the upstream unit is correct and we should reflect that in the nixos module like we usually do. Normally when an upstream unit has a `WantedBy`, we just create the same `wantedBy` in the nixos module because our unit generation logic doesn't try to use the `[Install]` section of upstream units.

That said, it does seem like a bit of an upstream bug for two other reasons.

1. The lack of ordering. There's nothing ensuring the cryptsetup service happens *after* the socket starts. In practice that probably won't ever be an issue, because systemd should be able to make a socket much quicker than systemd-cryptsetup can get through the whole disk decryption process. But it's still technically wrong.
2. For systems that actually depend on the PCR extension for security reasons, it seems really bad for the service to succeed when it fails to do the measurement. I feel like upstream needs to be changed so that can't happen. For automatic TPM2 unlocked disks, the rule of thumb should *really* be to drop the key if there's any hint of a problem.
