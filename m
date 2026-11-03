From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Tue, 03 Nov 2026 20:46:18 +0000
Message-ID: <582268.c6615028716@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#issuecomment-6615028716
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something fairly typical in TPM2 setups is a technique known as "capping" or "separating" PCRs, where a value is measured into a PCR purely to indicate a shift in timeline or phase rather than measure any state.

Oh and yeah, systemd does this nowadays as well afaik, by way of [`systemd-pcrosseparator.service`](https://www.freedesktop.org/software/systemd/man/latest/systemd-pcrosseparator.service.html), which just measures the word `os-separator` into a variety of registers that are commonly used during the pre-boot phase.
