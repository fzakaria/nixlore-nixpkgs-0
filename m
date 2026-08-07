From: "mmclinton" <mmclinton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-mic: init at 0.8.0
Date: Fri, 07 Aug 2026 01:07:47 +0000
Message-ID: <540834.c5210744010@nixpkgs.nixlore.dev>
In-Reply-To: <540834@nixpkgs.nixlore.dev>
References: <540834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540834#issuecomment-5210744010
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000,

Following up on your review from July 18. Both points have been addressed since then:

- `LD_LIBRARY_PATH` carries only the six libraries winit dlopens.
  `fontconfig` and `pipewire` resolve through RUNPATH and stay in
  `buildInputs`, and the daemon's wrapper is gone entirely; it links only
  `libpipewire` and execs nothing.
- `rustPlatform.bindgenHook` replaces the manual `clang` + `LIBCLANG_PATH`
  setup.

The PR is now at 0.8.0, a GUI release. Since the 0.7.0 revision the expression is unchanged apart from `version` and the two hashes; it is rebased on current master, and `nix fmt`, `nixpkgs-vet`, the version check and CI are all green.

No urgency; just flagging that it is ready whenever you have time to take another look.

Thanks again for the review.
