From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Mon, 02 Nov 2026 13:14:17 +0000
Message-ID: <577286.c6578050019@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6578050019
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay. In principle, the fetch-deepfilternet.mjs FOD could also be completely skipped and replaced with a simple copy and a pkgs.fetchzip for `DeepFilterNet3_onnx.tar.gz`. As long as upstream doesn't switch to different models, these should be stable (I can't judge if that should be expected). The way it's currently done has the advantage of probably not ever requiring any manual changes as long as the script stays in place, of course.

For the bundled df_bg.wasm, it would be preferable to build this from source if possible. There is a [derivation for DeepFilterNet](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/deepfilternet/package.nix) already, which could be extended to also [build libDF as mezon-noise-suppression does too](https://github.com/mezonai/mezon-noise-suppression#building-wasm-from-source-contributors).

I would prefer this to get merged as is for now tho, so it lands before NixOS 26.11 branches off and more people start to depend on the sable v1 package.
