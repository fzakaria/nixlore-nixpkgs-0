From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Sat, 01 Nov 2025 17:33:49 +0000
Message-ID: <457185.c3476600391@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3476600391
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That will keep using our wrapped Clang to build with the wrong `--target=…` on Clang platforms, which is not ideal. I’d suggest dropping the Clang conditional, or perhaps refining to `stdenv.targetPlatform.config != "wasm32-unknown-none"` or something. We should also be able to drop the `hardeningDisable` as a result.
