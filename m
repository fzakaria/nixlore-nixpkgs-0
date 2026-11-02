From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: split patchelf invocation for non-PIE binary
Date: Mon, 02 Nov 2026 13:30:16 +0000
Message-ID: <581673.r5737285631@nixpkgs.nixlore.dev>
In-Reply-To: <581673@nixpkgs.nixlore.dev>
References: <581673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581673#pullrequestreview-5737285631
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix! I can confirm the issue: the root cause is a regression in patchelf 0.19.2 (NixOS/patchelf#674, tracked in #577387), which produces overlapping LOAD segments on ET_EXEC binaries when interpreter and RPATH are set in one call. The bump has already been reverted on staging, and upstream 0.19.3 fixes it as well (I tested it on the AnyDesk binary).

Could you apply @SandaruKasa's suggestion (comment outside the bash string) and reword the comment to point to the actual cause, so we know when the workaround can be dropped? Something like:
```nix
# Work around a patchelf 0.19.2 regression (NixOS/patchelf#674): passing
# --set-interpreter and --set-rpath in one call yields overlapping LOAD
# segments on ET_EXEC binaries. Fixed upstream in 0.19.3.
```
