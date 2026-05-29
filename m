From: "bglgwyng" <bglgwyng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Fri, 29 May 2026 11:44:30 +0000
Message-ID: <521961.c4574547209@nixpkgs.nixlore.dev>
In-Reply-To: <521961@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#issuecomment-4574547209
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uncenter I fixed clang to use `${pkgsCross.wasi32.stdenv.cc}/bin/wasm32-unknown-wasi-ld`, which is more reliable. The real problem is that `${pkgsCross.wasi32.stdenv.cc}/bin/wasm32-unknown-wasi-clang` uses `wasm-ld` from `PATH` instead of `${pkgsCross.wasi32.stdenv.cc}/bin/wasm32-unknown-wasi-ld`. I think the right fix is to wrap `wasm32-unknown-wasi-clang` so that it uses tools from `${pkgsCross.wasi32.stdenv.cc}`.
