From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Tue, 03 Nov 2026 21:30:10 +0000
Message-ID: <582268.c6615896889@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#issuecomment-6615896889
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh and yeah, systemd does this nowadays as well afaik, by way of [systemd-pcrosseparator.service](https://www.freedesktop.org/software/systemd/man/latest/systemd-pcrosseparator.service.html), which just measures the word os-separator into a variety of registers that are commonly used during the pre-boot phase.

Right, but that's about measuring a separator on different PCRs before initrd starts using the TPM2 at all, and its failure doesn't cause boot failure anyway, so it doesn't really address the problem in this case at all.
