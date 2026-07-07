From: "bglgwyng" <bglgwyng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Tue, 07 Jul 2026 04:55:19 +0000
Message-ID: <521961.rc3533712198@nixpkgs.nixlore.dev>
In-Reply-To: <521961.rc3500887289@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev> <521961.rc3500887289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#discussion_r3533712198
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix

After rechecking this, rebasing would leave only the runtime `tree-sitter build --wasm` wrapper changes. The remaining change still depends on pulling in `pkgsCross.wasi32.stdenv.cc` from the regular `tree-sitter` derivation, which is the eval-time concern raised above. Would it be better to close this for now?
