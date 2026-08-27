From: "vodkya" <vodkya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tetrio-plus: 0.27.7 -> 0.28.1, update tpsecore wasm source, tpsecore: 0.1.1 -> 0.1.1-unstable-2026-04-06
Date: Thu, 27 Aug 2026 23:34:57 +0000
Message-ID: <557179.c5446475449@nixpkgs.nixlore.dev>
In-Reply-To: <557179@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179#issuecomment-5446475449
X-GitHub-Login: vodkya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i decided not to use buildRustPackage's build and install implementations specifically because of the issue you brought up in asdfer-1234's pr (building for the host platform by default). it wasn't designed with wasm in mind (cross compilation also isn't very clean with wasm). using cargo directly in buildPhase is simpler, just like it did with wasm-pack.
