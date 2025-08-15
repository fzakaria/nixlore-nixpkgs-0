From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends-1.4.0: hang on lt-scanimage: trying to stop scanner
Date: Fri, 15 Aug 2025 08:55:59 +0000
Message-ID: <431528.c3190992498@nixpkgs.nixlore.dev>
In-Reply-To: <431528@nixpkgs.nixlore.dev>
References: <431528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431528#issuecomment-3190992498
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for mentioning you use the scansnap option. To obtain the same derivation as the original report, one needs to build `NIXPKGS_ALLOW_UNFREE=1 nix-build -E "with import ./. {}; sane-backends.override { scanSnapDriversUnfree = true; }" ` on top of commit 18b83096918e5a6a4ca0a0801cb29c8d7edd9584 of nixpkgs.
However I build this derivation 4 times with ` nix-build /nix/store/cilq9pfa8rlkl81wwnrmszcrrar2h2rr-sane-backends-1.4.0.drv --check` and it simply builds for me.

In the meantime the PR I linked earlier reached nixos-unstable https://nixpk.gs/pr-tracker.html?pr=432780 Can you upgrade and report it it fixes the issue for you ?
