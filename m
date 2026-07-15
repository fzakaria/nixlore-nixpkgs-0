From: "bglgwyng" <bglgwyng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Wed, 15 Jul 2026 02:58:09 +0000
Message-ID: <521961.rc3584167226@nixpkgs.nixlore.dev>
In-Reply-To: <521961.rc3500887289@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev> <521961.rc3500887289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#discussion_r3584167226
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix

Just to clarify: do you mean adding the runtime `tree-sitter build --wasm` support as a separate opt-in native wrapper, or relying on the cross-built grammar derivations from #534687 instead?

If you mean the former, I don't currently see a way to implement it without referencing `pkgsCross.wasi32.stdenv.cc` from the native derivation. In that case, I think the best option is to close this for now.
