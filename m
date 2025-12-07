From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.42 -> 0.3.1
Date: Sun, 07 Dec 2025 12:25:16 +0000
Message-ID: <440520.c3621971485@nixpkgs.nixlore.dev>
In-Reply-To: <440520@nixpkgs.nixlore.dev>
References: <440520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440520#issuecomment-3621971485
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If idmail requires an older version, I'd suggest pinning that version or creating an older version if nix maintainers allow. You could also vendor it from the source.

The only reason idmail requires the older cargo-leptos is because it depends on an older version of wasm-bindgen, which used to be hardcoded. Since cargo-leptos 0.3.1 uses the wasm-bindgen binary from path now instead of hardcoding it as a library, we should be able to build idmail with the latest cargo-leptos as long as we pass the correct version of wasm-bindgen-cli as a nativeBuildInput (which already exists as multiple versions in nixpkgs anyways).

Would love to actually test this but need to unbreak my PC first..
